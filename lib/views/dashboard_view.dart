import 'package:assignment4/views/employee_view.dart';
import 'package:assignment4/views/grid_screen_view.dart';
import 'package:flutter/material.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dashboard Screen")),
      body: Center(
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const EmployeeView()),
                  );
                },
                child: Text("Employee Screen"),
              ),
            ),

            SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const GridScreenView()),
                  );
                },
                child: Text("Grid View"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
