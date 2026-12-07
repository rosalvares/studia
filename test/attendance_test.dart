import 'package:flutter_test/flutter_test.dart';
import 'package:studia/features/academic/attendance.dart';
void main(){
 test('empty attendance has no percentage',()=>expect(attendancePercentage([]),isNull));
 test('three of four sessions attended',()=>expect(attendancePercentage([{'status':'present'},{'status':'present'},{'status':'present'},{'status':'absent'}]),75));
 test('all absent',()=>expect(attendancePercentage([{'status':'absent'}]),0));
}
