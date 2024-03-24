import 'dart:convert';

User userFromJson(String str) => User.fromJson(json.decode(str));

String userToJson(User data) => json.encode(data.toJson());

class User {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String password;
  final String address;
  final String contact;
  final List<dynamic> notes;
  final int v;
  final String token;

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
    required this.address,
    required this.contact,
    required this.notes,
    required this.v,
    required this.token,
  });

  User copyWith({
    String? id,
    String? firstName,
    String? lastName,
    String? email,
    String? password,
    String? address,
    String? contact,
    List<dynamic>? notes,
    int? v,
    String? token,
  }) =>
      User(
        id: id ?? this.id,
        firstName: firstName ?? this.firstName,
        lastName: lastName ?? this.lastName,
        email: email ?? this.email,
        password: password ?? this.password,
        address: address ?? this.address,
        contact: contact ?? this.contact,
        notes: notes ?? this.notes,
        v: v ?? this.v,
        token: token ?? this.token,
      );

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["_id"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        email: json["email"],
        password: json["password"],
        address: json["address"],
        contact: json["contact"],
        notes: List<dynamic>.from(json["notes"].map((x) => x)),
        v: json["__v"],
        token: json["token"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "firstName": firstName,
        "lastName": lastName,
        "email": email,
        "password": password,
        "address": address,
        "contact": contact,
        "notes": List<dynamic>.from(notes.map((x) => x)),
        "__v": v,
        "token": token,
      };
}
