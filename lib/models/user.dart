import 'package:taskflow_api/models/address.dart';
import 'package:taskflow_api/models/company.dart';

class User {
  final int id;
  final String name;
  final String username;
  final String email;
  final Address address;
  final String phone;
  final String website;
  final Company company;

  User({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.address,
    required this.phone,
    required this.website,
    required this.company,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      name: json['name']?.toString() ?? '',
      username: json['username']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      address: Address.fromJson(Map<String, dynamic>.from(json['address'] ?? {})),
      phone: json['phone']?.toString() ?? '',
      website: json['website']?.toString() ?? '',
      company: Company.fromJson(Map<String, dynamic>.from(json['company'] ?? {})),
    );
  }

  String get avatarUrl {
    final formattedName = name.replaceAll(' ', '+');
    return 'https://ui-avatars.com/api/?name=$formattedName&background=random&size=128';
  }
}
