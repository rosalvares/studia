import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/academic_repository.dart';
import 'features/academic/academic_screen.dart';

final repositoryProvider = Provider<AcademicRepository>((ref) => throw StateError('Repository not initialized'));
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final repository = await AcademicRepository.open(prefs);
  runApp(ProviderScope(overrides: [repositoryProvider.overrideWithValue(repository)], child: Consumer(builder: (context, ref, child) => Studia(prefs, ref.watch(repositoryProvider)))));
}
