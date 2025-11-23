// lib/data/models/complaint_model.dart

class ComplaintModel {
  final String? complaintId;
  final String name;
  final String mobile;
  final String taluka;
  final String village;
  final String type;
  final String description;
  final String status;
  final String? createdAt;

  ComplaintModel({
    this.complaintId,
    required this.name,
    required this.mobile,
    required this.taluka,
    required this.village,
    required this.type,
    required this.description,
    this.status = "Pending",
    this.createdAt,
  });

  /// Convert JSON to Model
  factory ComplaintModel.fromJson(Map<String, dynamic> json) {
    return ComplaintModel(
      complaintId: json['complaintId']?.toString(),
      name: json['name'] ?? '',
      mobile: json['mobile'] ?? '',
      taluka: json['taluka'] ?? '',
      village: json['village'] ?? '',
      type: json['type'] ?? '',
      description: json['description'] ?? '',
      status: json['status'] ?? 'Pending',
      createdAt: json['createdAt']?.toString(),
    );
  }

  /// Convert Model to JSON
  Map<String, dynamic> toJson() {
    return {
      "complaintId": complaintId,
      "name": name,
      "mobile": mobile,
      "taluka": taluka,
      "village": village,
      "type": type,
      "description": description,
      "status": status,
      "createdAt": createdAt,
    };
  }
}
