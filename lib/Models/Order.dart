import 'dart:convert';

/// =======================
/// Order Model
/// =======================
class OrderModel {
  final int id;
  final int realsId;
  final int clientsId;
  final String status;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final RealData? real;
  final ClientData? client;

  OrderModel({
    required this.id,
    required this.realsId,
    required this.clientsId,
    required this.status,
    this.createdAt,
    this.updatedAt,
    this.real,
    this.client,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      realsId: json['reals_id'],
      clientsId: json['clients_id'],
      status: json['status'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
      real: json['reals'] != null
          ? RealData.fromJson(json['reals'])
          : null,
      client: json['client'] != null
          ? ClientData.fromJson(json['client'])
          : null,
    );
  }
}

/// =======================
/// Real Data
/// =======================
class RealData {
  final int id;
  final int ctiysId;
  final int subcitiesId;
  final int? typesId;
  final String name;
  final String? price;
  final String? statusAccount;
  final String? status;
  final String? loca;
  final String? details;
  final String? commission;
  final String? nameSel;
  final String? priceSel;
  final String? becuse;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<RealImage> images;

  RealData({
    required this.id,
    required this.ctiysId,
    required this.subcitiesId,
    this.typesId,
    required this.name,
    this.price,
    this.statusAccount,
    this.status,
    this.loca,
    this.details,
    this.commission,
    this.nameSel,
    this.priceSel,
    this.becuse,
    this.createdAt,
    this.updatedAt,
    this.images = const [],
  });

  factory RealData.fromJson(Map<String, dynamic> json) {
    return RealData(
      id: json['id'],
      ctiysId: json['ctiys_id'],
      subcitiesId: json['subcities_id'],
      typesId: json['types_id'],
      name: json['name'],
      price: json['price'],
      statusAccount: json['status_account'],
      status: json['status'],
      loca: json['loca'],
      details: json['details'],
      commission: json['commission'],
      nameSel: json['name_sel'],
      priceSel: json['price_sel'],
      becuse: json['becuse'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
      images: json['images'] != null
          ? (json['images'] as List)
          .map((e) => RealImage.fromJson(e))
          .toList()
          : [],
    );
  }
}

/// =======================
/// Real Image
/// =======================
class RealImage {
  final int id;
  final String image;

  RealImage({
    required this.id,
    required this.image,
  });

  factory RealImage.fromJson(Map<String, dynamic> json) {
    return RealImage(
      id: json['id'],
      image: json['image'],
    );
  }
}

/// =======================
/// Client Data
/// =======================
class ClientData {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  ClientData({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory ClientData.fromJson(Map<String, dynamic> json) {
    return ClientData(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      status: json['status'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
    );
  }
}

/// =======================
/// Helper: parse list
/// =======================
List<OrderModel> ordersFromJson(String body) {
  final List data = jsonDecode(body);
  return data.map((e) => OrderModel.fromJson(e)).toList();
}
