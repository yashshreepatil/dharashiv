import 'package:flutter/material.dart';
import '../../../data/models/taluka_model.dart';

class TalukaDetailScreen extends StatelessWidget {
  final TalukaModel taluka;

  const TalukaDetailScreen({super.key, required this.taluka});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(taluka.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              taluka.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text("Taluka ID: ${taluka.id}"),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: () {
                // TODO: Add complaint navigation
              },
              child: const Text("View Complaints"),
            ),
          ],
        ),
      ),
    );
  }
}
