import 'dart:convert';

Registration registrationFromJson(String str) =>
    Registration.fromJson(json.decode(str));

String registrationToJson(Registration data) => json.encode(data.toJson());

class Registration {
  int? id;
  String? name;
  String? email;
  String? phone;
  String? uniqueCode;
  bool? hasAttended;
  bool? isApproved;
  DateTime? approvedAt;
  DateTime? attendedAt;
  DateTime? lastBlastedAt;
  DateTime? lastSuccessfulSentAt;
  int? whatsappSendAttempts;
  Map<String, dynamic>? extras;
  int? eventId;

  // Soft delete
  dynamic deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;

  // Appended attributes
  String? qrPath;
  String? qrFullPath;
  String? messageStatus;

  // Asita-specific extras (dari backend extras field)
  String? companyName;           // Nama Perusahaan
  String? nia;                   // NIA
  String? position;              // Jabatan
  String? whatsappNumberParticipant; // No. WA Participant

  Registration({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.uniqueCode,
    this.hasAttended,
    this.isApproved,
    this.approvedAt,
    this.attendedAt,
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
    this.messageStatus,
    this.companyName,
    this.nia,
    this.position,
    this.whatsappNumberParticipant,
  });

  factory Registration.fromJson(Map<String, dynamic> json) {
    // Parse extras as Map
    Map<String, dynamic>? extrasMap;
    if (json["extras"] != null) {
      if (json["extras"] is Map) {
        extrasMap = Map<String, dynamic>.from(json["extras"]);
      } else if (json["extras"] is String) {
        try {
          extrasMap = Map<String, dynamic>.from(jsonDecode(json["extras"]));
        } catch (e) {
          extrasMap = null;
        }
      }
    }

    return Registration(
      id: json["id"] != null ? int.tryParse(json["id"].toString()) : null,
      name: json["name"]?.toString(),
      email: json["email"]?.toString(),
      phone: json["phone"]?.toString(),
      uniqueCode: json["unique_code"]?.toString(),
      hasAttended: json["has_attended"] == 1 || json["has_attended"] == '1' || json["has_attended"] == true || json["has_attended"] == 'true',
      isApproved: json["is_approved"] == 1 || json["is_approved"] == '1' || json["is_approved"] == true || json["is_approved"] == 'true',
      approvedAt: json["approved_at"] == null
          ? null
          : DateTime.tryParse(json["approved_at"].toString()),
      attendedAt: json["attended_at"] == null
          ? null
          : DateTime.tryParse(json["attended_at"].toString()),
      lastBlastedAt: json["last_blasted_at"] == null
          ? null
          : DateTime.tryParse(json["last_blasted_at"].toString()),
      lastSuccessfulSentAt: json["last_successful_sent_at"] == null
          ? null
          : DateTime.tryParse(json["last_successful_sent_at"].toString()),
      whatsappSendAttempts: json["whatsapp_send_attempts"] != null 
          ? int.tryParse(json["whatsapp_send_attempts"].toString()) 
          : null,
      extras: extrasMap,
      eventId: json["event_id"] != null 
          ? int.tryParse(json["event_id"].toString()) 
          : null,
      deletedAt: json["deleted_at"],
      createdAt: json["created_at"] == null
          ? null
          : DateTime.tryParse(json["created_at"].toString()),
      updatedAt: json["updated_at"] == null
          ? null
          : DateTime.tryParse(json["updated_at"].toString()),
      qrPath: json["qr_path"]?.toString(),
      qrFullPath: json["qr_full_path"]?.toString(),
      messageStatus: json["message_status"]?.toString(),
      // Parse Asita-specific fields from extras or direct attributes
      companyName: (json["company_name"] ?? extrasMap?["company_name"])?.toString(),
      nia: (json["nia"] ?? extrasMap?["nia"])?.toString(),
      position: (json["position"] ?? extrasMap?["position"])?.toString(),
      whatsappNumberParticipant: (json["whatsapp_number_participant"] ?? extrasMap?["whatsapp_number_participant"])?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "phone": phone,
    "unique_code": uniqueCode,
    "has_attended": hasAttended,
    "is_approved": isApproved,
    "approved_at": approvedAt?.toIso8601String(),
    "attended_at": attendedAt?.toIso8601String(),
    "last_blasted_at": lastBlastedAt?.toIso8601String(),
    "last_successful_sent_at": lastSuccessfulSentAt?.toIso8601String(),
    "whatsapp_send_attempts": whatsappSendAttempts,
    "extras": extras,
    "event_id": eventId,
    "deleted_at": deletedAt,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "qr_path": qrPath,
    "qr_full_path": qrFullPath,
    "message_status": messageStatus,
    "company_name": companyName,
    "nia": nia,
    "position": position,
    "whatsapp_number_participant": whatsappNumberParticipant,
  };

  // Helper methods untuk extras
  String? getExtra(String key) => extras?[key]?.toString();

  void setExtra(String key, dynamic value) {
    extras ??= {};
    extras![key] = value;
  }

  // Display helpers
  String get displayCompanyName => companyName ?? '-';
  String get displayNia => nia ?? '-';
  String get displayPosition => position ?? '-';
  String get displayWhatsapp => whatsappNumberParticipant ?? '-';
}