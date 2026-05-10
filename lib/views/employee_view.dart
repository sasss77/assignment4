import 'package:flutter/material.dart';

class EmployeeView extends StatelessWidget {
  const EmployeeView({super.key});

  // Dummy employee data
  final List<Map<String, String>> _employees = const [
    {
      'empID': 'EMP001',
      'fullName': 'Saugat Paneru',
      'gender': 'Male',
      'department': 'Engineering',
      'username': 'aarav.sharma',
      'password': '********',
    },
    {
      'empID': 'EMP002',
      'fullName': 'Priya Thapa',
      'gender': 'Female',
      'department': 'Design',
      'username': 'priya.thapa',
      'password': '********',
    },
    {
      'empID': 'EMP003',
      'fullName': 'Rohan Karki',
      'gender': 'Male',
      'department': 'Marketing',
      'username': 'rohan.karki',
      'password': '********',
    },
    {
      'empID': 'EMP004',
      'fullName': 'Sita Rai',
      'gender': 'Female',
      'department': 'HR',
      'username': 'sita.rai',
      'password': '********',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Employees"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _employees.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final emp = _employees[index];
          return Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildRow(Icons.badge_outlined, 'Emp ID', emp['empID']!),
                  const Divider(height: 20),
                  _buildRow(
                    Icons.person_outline,
                    'Full Name',
                    emp['fullName']!,
                  ),
                  const Divider(height: 20),
                  _buildRow(Icons.wc_outlined, 'Gender', emp['gender']!),
                  const Divider(height: 20),
                  _buildRow(
                    Icons.business_outlined,
                    'Department',
                    emp['department']!,
                  ),
                  const Divider(height: 20),
                  _buildRow(
                    Icons.alternate_email,
                    'Username',
                    emp['username']!,
                  ),
                  const Divider(height: 20),
                  _buildRow(Icons.lock_outline, 'Password', emp['password']!),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: const Color(0xFF003061)),
        const SizedBox(width: 10),
        SizedBox(
          width: 100,
          child: Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Color(0xFF64748B),
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              color: Color(0xFF1A1A1A),
            ),
          ),
        ),
      ],
    );
  }
}
