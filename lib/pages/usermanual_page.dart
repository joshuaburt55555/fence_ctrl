import 'package:flutter/material.dart';
import 'package:flutter_dash/flutter_dash.dart';

class UsermanualPage extends StatelessWidget {
  const UsermanualPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue[50],
      appBar: AppBar(
        title: const Text('User Manual'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: SizedBox(
          width: double.infinity,
          child: Card(
            color: Colors.white,
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [
                  Text(
                    'Guides to the system user',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.lightBlue),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'User can view amount of voltage used by Electric fence',
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 5),
                  Dash(
                    direction: Axis.horizontal,
                    length: 300,
                    dashLength: 6,
                    dashColor: Colors.grey,
                  ),
                  SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.lightBlue),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'User can view amount of voltage used by Electric fence',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
