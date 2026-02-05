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

  // Mitsubishi-specific extras (dari backend extras field)
  String? vehicle;           // Tipe kendaraan (Pajero, Xpander, dll)
  String? dealerBranch;      // Cabang dealer
  String? assistantSales;    // Nama sales
  String? dealer;            // Nama dealer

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
    this.vehicle,
    this.dealerBranch,
    this.assistantSales,
    this.dealer,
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
      id: json["id"],
      name: json["name"],
      email: json["email"],
      phone: json["phone"],
      uniqueCode: json["unique_code"],
      hasAttended: json["has_attended"] == 1 || json["has_attended"] == true,
      isApproved: json["is_approved"] == 1 || json["is_approved"] == true,
      approvedAt: json["approved_at"] == null
          ? null
          : DateTime.parse(json["approved_at"]),
      attendedAt: json["attended_at"] == null
          ? null
          : DateTime.parse(json["attended_at"]),
      lastBlastedAt: json["last_blasted_at"] == null
          ? null
          : DateTime.parse(json["last_blasted_at"]),
      lastSuccessfulSentAt: json["last_successful_sent_at"] == null
          ? null
          : DateTime.parse(json["last_successful_sent_at"]),
      whatsappSendAttempts: json["whatsapp_send_attempts"],
      extras: extrasMap,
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
      messageStatus: json["message_status"],
      // Parse Mitsubishi-specific fields from extras or direct attributes
      vehicle: json["vehicle"] ?? extrasMap?["vehicle"],
      dealerBranch: json["dealer_branch"] ?? extrasMap?["dealer_branch"],
      assistantSales: json["assistant_sales"] ?? extrasMap?["assistant_sales"],
      dealer: json["dealer"] ?? extrasMap?["dealer"],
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
    "vehicle": vehicle,
    "dealer_branch": dealerBranch,
    "assistant_sales": assistantSales,
    "dealer": dealer,
  };

  // Helper methods untuk extras
  String? getExtra(String key) => extras?[key]?.toString();

  void setExtra(String key, dynamic value) {
    extras ??= {};
    extras![key] = value;
  }

  // Display helpers
  String get displayVehicle => vehicle ?? '-';
  String get displayDealer => dealer ?? '-';
  String get displayDealerBranch => dealerBranch ?? '-';
  String get displayAssistantSales => assistantSales ?? '-';
}