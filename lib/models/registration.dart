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
  DateTime? attendedAt;
  DateTime? approvedAt;
  dynamic lastBlastedAt;
  dynamic lastSuccessfulSentAt;
  int? whatsappSendAttempts;
  Extras? extras;
  int? eventId;
  dynamic deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? qrPath;
  String? qrFullPath;
  Seat? seat;

  Registration({
    this.id,
    this.name,
    this.email,
    this.phone,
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
  });

  factory Registration.fromJson(Map<String, dynamic> json) => Registration(
    id: json["id"],
    name: json["name"],
    email: json["email"],
    phone: json["phone"],
    uniqueCode: json["unique_code"],
    hasAttended: json["has_attended"] == 1 ? true : false,
    isApproved: json["is_approved"] == 1 ? true : false,
    attendedAt:
        json["attended_at"] == null
            ? null
            : DateTime.parse(json["attended_at"]),
    approvedAt:
        json["approved_at"] == null
            ? null
            : DateTime.parse(json["approved_at"]),
    lastBlastedAt: json["last_blasted_at"],
    lastSuccessfulSentAt: json["last_successful_sent_at"],
    whatsappSendAttempts: json["whatsapp_send_attempts"],
    extras: json["extras"] == null ? null : Extras.fromJson(json["extras"]),
    eventId: json["event_id"],
    deletedAt: json["deleted_at"],
    createdAt:
        json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt:
        json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    qrPath: json["qr_path"],
    qrFullPath: json["qr_full_path"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "phone": phone,
    "unique_code": uniqueCode,
    "has_attended": hasAttended,
    "is_approved": isApproved,
    "attended_at": attendedAt?.toIso8601String(),
    "approved_at": approvedAt?.toIso8601String(),
    "last_blasted_at": lastBlastedAt,
    "last_successful_sent_at": lastSuccessfulSentAt,
    "whatsapp_send_attempts": whatsappSendAttempts,
    "extras": extras?.toJson(),
    "event_id": eventId,
    "deleted_at": deletedAt,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "qr_path": qrPath,
    "qr_full_path": qrFullPath,
  };
}

class Extras {
  String? type;
  bool? isVip;
  bool? isPers;
  String? organization;
  String? jobTitle;

  Extras({
    this.type,
    this.isVip,
    this.isPers,
    this.organization,
    this.jobTitle,
  });

  factory Extras.fromJson(Map<String, dynamic> json) => Extras(
    type: json["type"],
    isVip: json["is_vip"],
    isPers: json["is_pers"],
    organization: json["organization"],
    jobTitle: json["job_title"],
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    "is_vip": isVip,
    "is_pers": isPers,
    "organization": organization,
  };
}

class Seat {
  int? id;
  String? label;
  String? type;
  String? groupName;
  dynamic row;
  dynamic column;
  int? registrationId;
  dynamic eventId;
  DateTime? createdAt;
  DateTime? updatedAt;
  bool? isAvailable;

  Seat({
    this.id,
    this.label,
    this.type,
    this.groupName,
    this.row,
    this.column,
    this.registrationId,
    this.eventId,
    this.createdAt,
    this.updatedAt,
    this.isAvailable,
  });

  factory Seat.fromJson(Map<String, dynamic> json) => Seat(
    id: json["id"],
    label: json["label"],
    type: json["type"],
    groupName: json["group_name"],
    row: json["row"],
    column: json["column"],
    registrationId: json["registration_id"],
    eventId: json["event_id"],
    createdAt:
        json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt:
        json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    isAvailable: json["is_available"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "label": label,
    "type": type,
    "group_name": groupName,
    "row": row,
    "column": column,
    "registration_id": registrationId,
    "event_id": eventId,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "is_available": isAvailable,
  };
}
