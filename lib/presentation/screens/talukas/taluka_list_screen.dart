import 'package:dharashiv_social_services/core/utils/language_notifier.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/taluka_provider.dart';
import '../../../data/models/taluka_model.dart';

class TalukaListScreen extends StatefulWidget {
  final String selectedLanguage; // en / mr\
  //final language = Provider.of<LanguageNotifier>(context).languageCode;


  const TalukaListScreen({super.key, required this.selectedLanguage});

  @override
  State<TalukaListScreen> createState() => _TalukaListScreenState();
}

class _TalukaListScreenState extends State<TalukaListScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<TalukaProvider>(context, listen: false).fetchTalukas();
  }

  String resolveName(TalukaModel taluka) {
    return widget.selectedLanguage == "mr"
        ? taluka.nameMr
        : taluka.nameEn;
  }

  @override
  @override
Widget build(BuildContext context) {
  final talukaProvider = Provider.of<TalukaProvider>(context);
  final language = Provider.of<LanguageNotifier>(context).languageCode;


  return Scaffold(
    appBar: AppBar(
      title: Text(language == "mr" ? "तालुके" : "Talukas"),
    ),
    body: talukaProvider.isLoading
        ? Center(child: CircularProgressIndicator())
        : ListView.builder(
            itemCount: talukaProvider.talukas.length,
            itemBuilder: (context, index) {
              final taluka = talukaProvider.talukas[index];

              final displayName = (language == "mr")
                  ? taluka.nameMr
                  : taluka.nameEn;

              return Card(
                child: ListTile(
                  title: Text(displayName),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      "/taluka_detail",
                      arguments: taluka,
                    );
                  },
                ),
              );
            },
          ),
  );
}

}
