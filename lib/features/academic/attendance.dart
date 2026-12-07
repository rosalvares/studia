double? attendancePercentage(List<dynamic> records) => records.isEmpty ? null : 100 * records.where((r) => r['status'] == 'present').length / records.length;
