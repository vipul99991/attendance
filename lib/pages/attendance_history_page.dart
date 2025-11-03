import 'package:flutter/material.dart';

class AttendanceHistoryPage extends StatelessWidget {
  const AttendanceHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample attendance data
    final attendanceRecords = [
      {
        'date': 'Today',
        'checkIn': '09:00 AM',
        'checkOut': '06:00 PM',
        'status': 'Present',
        'hours': '9h 0m',
      },
      {
        'date': 'Yesterday',
        'checkIn': '08:45 AM',
        'checkOut': '05:30 PM',
        'status': 'Present',
        'hours': '8h 45m',
      },
      {
        'date': 'Nov 01, 2025',
        'checkIn': '09:15 AM',
        'checkOut': '06:15 PM',
        'status': 'Present',
        'hours': '9h 0m',
      },
      {
        'date': 'Oct 31, 2025',
        'checkIn': '-',
        'checkOut': '-',
        'status': 'Absent',
        'hours': '0h 0m',
      },
      {
        'date': 'Oct 30, 2025',
        'checkIn': '10:00 AM',
        'checkOut': '07:00 PM',
        'status': 'Late',
        'hours': '9h 0m',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance History'),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue.shade50, Colors.blue.shade100],
          ),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatCard('Present', '18', Colors.green),
                  _buildStatCard('Absent', '2', Colors.red),
                  _buildStatCard('Late', '3', Colors.orange),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: attendanceRecords.length,
                itemBuilder: (context, index) {
                  final record = attendanceRecords[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      leading: CircleAvatar(
                        backgroundColor: _getStatusColor(record['status']!),
                        child: Icon(
                          _getStatusIcon(record['status']!),
                          color: Colors.white,
                        ),
                      ),
                      title: Text(
                        record['date']!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text(
                            'In: ${record['checkIn']} | Out: ${record['checkOut']}',
                          ),
                          Text('Hours: ${record['hours']}'),
                        ],
                      ),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: _getStatusColor(record['status']!),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          record['status']!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
        ),
      ],
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Present':
        return Colors.green;
      case 'Absent':
        return Colors.red;
      case 'Late':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'Present':
        return Icons.check_circle;
      case 'Absent':
        return Icons.cancel;
      case 'Late':
        return Icons.access_time;
      default:
        return Icons.help;
    }
  }
}
