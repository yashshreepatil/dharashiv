class TalukaModel {
  final String talukaId;
  final String nameEn;
  final String nameMr;

  TalukaModel({
    required this.talukaId,
    required this.nameEn,
    required this.nameMr,
  });

  factory TalukaModel.fromJson(Map<String, dynamic> json) {
    return TalukaModel(
      talukaId: json["talukaId"],
      nameEn: json["name"]["en"],
      nameMr: json["name"]["mr"],
    );
  }
}
