class Offer {
  int? id;
  int? ctiysId;
  int? subcitysId;
  int? typesId;

  String? name;
  String? price;
  String? status;
  String? becuse;
  String? details;
  String? commission;
  String? loca;
  String? nameSel;
  String? priceSel;

  DateTime? createdAt;
  DateTime? updatedAt;

  City? ctiys;
  SubCity? subcitys;
  Type? types;
  List<RealImage> images;

  Offer({
    this.id,
    this.ctiysId,
    this.subcitysId,
    this.typesId,
    this.name,
    this.price,
    this.status,
    this.becuse,
    this.details,
    this.commission,
    this.loca,
    this.nameSel,
    this.priceSel,
    this.createdAt,
    this.updatedAt,
    this.ctiys,
    this.subcitys,
    this.types,
    List<RealImage>? images,
  }) : images = images ?? [];

  /// ================= FROM JSON =================
  factory Offer.fromJson(Map<String, dynamic> json) {
    return Offer(
      id: json['id'],
      ctiysId: json['ctiys_id'],
      subcitysId: json['subcities_id'],
      typesId: json['types_id'],
      name: json['name'],
      price: json['price'],
      status: json['status'],
      becuse: json['becuse'],
      details: json['details'],
      commission: json['commission'],
      loca: json['loca'],
      nameSel: json['name_sel'],
      priceSel: json['price_sel'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
      ctiys:
      json['ctiys'] != null ? City.fromJson(json['ctiys']) : null,
      subcitys:
      json['subcitys'] != null ? SubCity.fromJson(json['subcitys']) : null,
      types:
      json['types'] != null ? Type.fromJson(json['types']) : null,
      images: json['images'] != null
          ? (json['images'] as List)
          .map((e) => RealImage.fromJson(e))
          .toList()
          : [],
    );
  }

  /// ================= TO JSON =================
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ctiys_id': ctiysId,
      'subcities_id': subcitysId,
      'types_id': typesId,
      'name': name,
      'price': price,
      'status': status,
      'becuse': becuse,
      'details': details,
      'commission': commission,
      'loca': loca,
      'name_sel': nameSel,
      'price_sel': priceSel,
    };
  }

  /// ================= HELPERS =================
  String get displayName => name ?? '—';
  String get displayPrice => price ?? '—';
  bool get hasImages => images.isNotEmpty;
  String get firstImage => hasImages ? images.first.name ?? '' : '';
}

/* ========================= CITY ========================= */

class City {
  int? id;
  String? name;
  List<SubCity>? subCities;

  City({this.id, this.name, this.subCities});

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json['id'],
      name: json['name'],
      subCities: json['sub_cities'] == null
          ? []
          : (json['sub_cities'] as List)
          .map((e) => SubCity.fromJson(e))
          .toList(),
    );
  }
}

/* ========================= SUB CITY ========================= */

class SubCity {
  int? id;
  int? ctiysId;
  String? name;
  String? status;

  SubCity({this.id, this.ctiysId, this.name, this.status});

  factory SubCity.fromJson(Map<String, dynamic> json) {
    return SubCity(
      id: json['id'],
      ctiysId: json['ctiys_id'],
      name: json['name'],
      status: json['status'],
    );
  }
}

/* ========================= TYPE ========================= */

class Type {
  int? id;
  String? name;
  String? status;
  String? commission;

  Type({this.id, this.name, this.status, this.commission});

  factory Type.fromJson(Map<String, dynamic> json) {
    return Type(
      id: json['id'],
      name: json['name'],
      status: json['status'],
      commission: json['commission'],
    );
  }
}

/* ========================= IMAGE ========================= */

class RealImage {
  int? id;
  int? realsId;
  String? name;

  RealImage({this.id, this.realsId, this.name});

  factory RealImage.fromJson(Map<String, dynamic> json) {
    return RealImage(
      id: json['id'],
      realsId: json['reals_id'],
      name: json['name'],
    );
  }
}
