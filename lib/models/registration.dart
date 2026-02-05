import 'dart:convert';

Registration registrationFromJson(String str) =>
    Registration.fromJson(json.decode(str));

String registrationToJson(Registration data) => json.encode(data.toJson());

class Registration {
  int? id;
  String? name;
  String? email;
  String? phone;
  String? companyName;
  String? businessClassification;
  String? businessType;
  String? sponsorName;
  String? paymentProof;
  String? uniqueCode;
  bool? hasAttended;
  bool? isApproved;
  DateTime? attendedAt;
  DateTime? approvedAt;
  DateTime? lastBlastedAt;
  DateTime? lastSuccessfulSentAt;
  int? whatsappSendAttempts;
  Extras? extras;
  int? eventId;
  dynamic deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? qrPath;
  String? qrFullPath;
  String? paymentProofPath;
  String? businessClassificationLabel;
  String? businessTypeLabel;
  String? messageStatus;

  Registration({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.companyName,
    this.businessClassification,
    this.businessType,
    this.sponsorName,
    this.paymentProof,
    this.uniqueCode,
    this.hasAttended,
    this.isApproved,
    this.attendedAt,
    this.approvedAt,
    this.lastBlastedAt,
    this.lastSuccessfulSentAt,
    this.whatsappSendAttempts,
    this.extras,
    this.eventId,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.qrPath,
    this.qrFullPath,
    this.paymentProofPath,
    this.businessClassificationLabel,
    this.businessTypeLabel,
    this.messageStatus,
  });

  factory Registration.fromJson(Map<String, dynamic> json) => Registration(
    id: json["id"],
    name: json["name"],
    email: json["email"],
    phone: json["phone"],
    companyName: json["company_name"],
    businessClassification: json["business_classification"],
    businessType: json["business_type"],
    sponsorName: json["sponsor_name"],
    paymentProof: json["payment_proof"],
    uniqueCode: json["unique_code"],
    hasAttended: json["has_attended"] == 1 || json["has_attended"] == true,
    isApproved: json["is_approved"] == 1 || json["is_approved"] == true,
    attendedAt: json["attended_at"] == null
        ? null
        : DateTime.parse(json["attended_at"]),
    approvedAt: json["approved_at"] == null
        ? null
        : DateTime.parse(json["approved_at"]),
    lastBlastedAt: json["last_blasted_at"] == null
        ? null
        : DateTime.parse(json["last_blasted_at"]),
    lastSuccessfulSentAt: json["last_successful_sent_at"] == null
        ? null
        : DateTime.parse(json["last_successful_sent_at"]),
    whatsappSendAttempts: json["whatsapp_send_attempts"],
    extras: json["extras"] == null ? null : Extras.fromJson(json["extras"]),
    eventId: json["event_id"],
    deletedAt: json["deleted_at"],
    createdAt: json["created_at"] == null
        ? null
        : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null
        ? null
        : DateTime.parse(json["updated_at"]),
    qrPath: json["qr_path"],
    qrFullPath: json["qr_full_path"],
    paymentProofPath: json["payment_proof_path"],
    businessClassificationLabel: json["business_classification_label"],
    businessTypeLabel: json["business_type_label"],
    messageStatus: json["message_status"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "phone": phone,
    "company_name": companyName,
    "business_classification": businessClassification,
    "business_type": businessType,
    "sponsor_name": sponsorName,
    "payment_proof": paymentProof,
    "unique_code": uniqueCode,
    "has_attended": hasAttended,
    "is_approved": isApproved,
    "attended_at": attendedAt?.toIso8601String(),
    "approved_at": approvedAt?.toIso8601String(),
    "last_blasted_at": lastBlastedAt?.toIso8601String(),
    "last_successful_sent_at": lastSuccessfulSentAt?.toIso8601String(),
    "whatsapp_send_attempts": whatsappSendAttempts,
    "extras": extras?.toJson(),
    "event_id": eventId,
    "deleted_at": deletedAt,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "qr_path": qrPath,
    "qr_full_path": qrFullPath,
    "payment_proof_path": paymentProofPath,
    "business_classification_label": businessClassificationLabel,
    "business_type_label": businessTypeLabel,
    "message_status": messageStatus,
  };
}

class Extras {
  String? type;
  String? organization;
  String? jobTitle;

  Extras({
    this.type,
    this.organization,
    this.jobTitle,
  });

  factory Extras.fromJson(Map<String, dynamic> json) => Extras(
    type: json["type"],
    organization: json["organization"],
    jobTitle: json["job_title"],
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    "organization": organization,
    "job_title": jobTitle,
  };
}