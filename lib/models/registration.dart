class Registration {
  int? id;
  String? name;
  String? email;
  String? phone;
  String? office;
  String? companyName;
  String? companyPhone;
  String? companyEmail;
  String? companyAddress;
  String? companyIndustry;
  String? uniqueCode;
  // int? hasAttended;
  DateTime? attendedAt;
  DateTime? lastBlastedAt;
  DateTime? lastSuccessfulSentAt;
  int? whatsappSendAttempts;
  AdditionalInfo? additionalInfo;
  DateTime? deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;
  bool? willAttend;
  String? prizeName;
  String? prizeImage;

  Registration({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.office,
    this.companyName,
    this.companyPhone,
    this.companyEmail,
    this.companyAddress,
    this.companyIndustry,
    this.uniqueCode,
    // this.hasAttended,
    this.attendedAt,
    this.lastBlastedAt,
    this.lastSuccessfulSentAt,
    this.whatsappSendAttempts,
    this.additionalInfo,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.willAttend,
    this.prizeName,
    this.prizeImage,
  });

  factory Registration.fromJson(Map<String, dynamic> json) => Registration(
    id: json["id"],
    name: json["name"],
    email: json["email"],
    phone: json["phone"],
    office: json["office"],
    companyName: json["company_name"],
    companyPhone: json["company_phone"],
    companyEmail: json["company_email"],
    companyAddress: json["company_address"],
    companyIndustry: json["company_industry"],
    uniqueCode: json["unique_code"],
    // hasAttended: json["has_attended"] ,
    attendedAt:
        json["attended_at"] != null
            ? DateTime.parse(json["attended_at"])
            : null,
    lastBlastedAt:
        json["last_blasted_at"] != null
            ? DateTime.parse(json["last_blasted_at"])
            : null,
    lastSuccessfulSentAt:
        json["last_successful_sent_at"] != null
            ? DateTime.parse(json["last_successful_sent_at"])
            : null,
    whatsappSendAttempts: json["whatsapp_send_attempts"],
    additionalInfo: AdditionalInfo.fromJson(json["additional_info"]),
    deletedAt:
        json["deleted_at"] != null ? DateTime.parse(json["deleted_at"]) : null,
    createdAt:
        json["created_at"] != null ? DateTime.parse(json["created_at"]) : null,
    updatedAt:
        json["updated_at"] != null ? DateTime.parse(json["updated_at"]) : null,
    willAttend: json["will_attend"],
    prizeName: json['winner'] != null ? json['winner']['reward']['name'] : null,
    prizeImage:
        json['winner'] != null ? json['winner']['reward']['image_path'] : null,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "phone": phone,
    "office": office,
    "company_name": companyName,
    "company_phone": companyPhone,
    "company_email": companyEmail,
    "company_address": companyAddress,
    "company_industry": companyIndustry,
    "unique_code": uniqueCode,
    // "has_attended": hasAttended,
    "attended_at": attendedAt?.toIso8601String(),
    "last_blasted_at": lastBlastedAt?.toIso8601String(),
    "last_successful_sent_at": lastSuccessfulSentAt?.toIso8601String(),
    "whatsapp_send_attempts": whatsappSendAttempts,
    "additional_info": additionalInfo?.toJson(),
    "deleted_at": deletedAt?.toIso8601String(),
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "will_attend": willAttend,
  };
}

class AdditionalInfo {
  bool? willAttend;
  String? areaCode;
  String? customerNumber;
  String? jkons;
  String? cmName;

  AdditionalInfo({
    this.willAttend,
    this.areaCode,
    this.customerNumber,
    this.jkons,
    this.cmName,
  });

  factory AdditionalInfo.fromJson(Map<String, dynamic> json) => AdditionalInfo(
    willAttend: json["will_attend"],
    areaCode: json["area_code"],
    customerNumber: json["customer_number"],
    jkons: json["jkons"],
    cmName: json["cm_name"],
  );

  Map<String, dynamic> toJson() => {
    "will_attend": willAttend,
    "area_code": areaCode,
    "customer_number": customerNumber,
    "jkons": jkons,
    "cm_name": cmName,
  };
}
