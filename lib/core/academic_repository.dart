import 'dart:convert';
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AcademicRepository {
  final Database db;
  final List<Map<String,dynamic>> subjects;
  AcademicRepository._(this.db,this.subjects);
  static Future<AcademicRepository> open(SharedPreferences prefs) async {
    final db = await openDatabase(p.join(await getDatabasesPath(),'studia.db'),version:1,onCreate:(db,version) async {
      await db.execute('CREATE TABLE subjects (id INTEGER PRIMARY KEY, payload TEXT NOT NULL)');
      await db.execute('CREATE TABLE records (id INTEGER PRIMARY KEY, subject_id INTEGER NOT NULL REFERENCES subjects(id) ON DELETE CASCADE, module TEXT NOT NULL, payload TEXT NOT NULL)');
      await db.execute('CREATE TABLE metadata (key TEXT PRIMARY KEY)');
    },onConfigure:(db)=>db.execute('PRAGMA foreign_keys = ON'));
    final subjects=<Map<String,dynamic>>[];
    for(final row in await db.query('subjects',orderBy:'id')) {
      final subject=Map<String,dynamic>.from(jsonDecode(row['payload'] as String) as Map);
      final records=<String,dynamic>{};
      for(final r in await db.query('records',where:'subject_id = ?',whereArgs:[row['id']],orderBy:'id')) {
        (records.putIfAbsent(r['module'] as String,()=> <dynamic>[]) as List).add(jsonDecode(r['payload'] as String));
      }
      subject['records']=records; subjects.add(subject);
    }
    final repo=AcademicRepository._(db,subjects);
    if((await db.query('metadata',where:'key = ?',whereArgs:['initialized'])).isEmpty){
      final legacy=jsonDecode(prefs.getString('subjects')??'[]') as List;
      subjects.addAll(legacy.map((e)=>Map<String,dynamic>.from(e as Map)));
      await repo.save(subjects);
    }
    return repo;
  }
  Future<void> save(List<Map<String,dynamic>> data) async {
    final snapshot=jsonDecode(jsonEncode(data)) as List;
    await db.transaction((tx) async {
      await tx.delete('records'); await tx.delete('subjects');
      for(final raw in snapshot){
        final subject=Map<String,dynamic>.from(raw as Map);
        final records=subject.remove('records') as Map? ?? {};
        final id=await tx.insert('subjects',{'payload':jsonEncode(subject)});
        for(final entry in records.entries){
          for(final record in entry.value as List){await tx.insert('records',{'subject_id':id,'module':entry.key,'payload':jsonEncode(record)});}
        }
      }
      await tx.insert('metadata',{'key':'initialized'},conflictAlgorithm:ConflictAlgorithm.ignore);
    });
  }
}
