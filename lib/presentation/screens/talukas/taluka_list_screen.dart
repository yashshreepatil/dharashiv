import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/taluka_provider.dart';
import 'taluka_detail_screen.dart';

class TalukaListScreen extends StatefulWidget {
  const TalukaListScreen({super.key});

  @override
  State<TalukaListScreen> createState() => _TalukaListScreenState();
}

class _TalukaListScreenState extends State<TalukaListScreen> {
  @override
  void initState() {
    super.initState();

    // Load Talukas when screen opens
    Future.microtask(() {
      Provider.of<TalukaProvider>(context, listen: false).loadTalukas();
    });
  }

  @override
  Widget build(BuildContext context) {
    final talukaProvider = Provider.of<TalukaProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Talukas")),

      body: talukaProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : talukaProvider.talukas.isEmpty
              ? const Center(child: Text("No Talukas Available"))
              : ListView.builder(
                  itemCount: talukaProvider.talukas.length,
                  itemBuilder: (context, index) {
                    final taluka = talukaProvider.talukas[index];

                    return ListTile(
                      title: Text(taluka.name),
                      subtitle: Text("ID: ${taluka.id}"),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TalukaDetailScreen(taluka: taluka),
                          ),
                        );
                      },
                    );
                  },
                ),
    );
  }
}
