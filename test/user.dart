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
      id: json['id'] as int,
      name: json['name'] as String,
      username: json['username'] as String,
      email: json['email'] as String,
      address: Address.fromJson(json['address'] as Map<String, dynamic>),
      phone: json['phone'] as String,
      website: json['website'] as String,
      company: Company.fromJson(json['company'] as Map<String, dynamic>),
    );
  }

  /// Generates a placeholder avatar URL based on the user's name.
  String get avatarUrl {
    // Using ui-avatars.com for generating simple, consistent avatars
    final formattedName = name.replaceAll(' ', '+');
    return 'https://ui-avatars.com/api/?name=$formattedName&background=random&size=128';
  }
}