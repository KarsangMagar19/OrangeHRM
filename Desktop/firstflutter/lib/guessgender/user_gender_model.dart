import 'dart:convert';

GenderModel genderModelFromJson(String str) =>
    GenderModel.fromJson(json.decode(str));

String genderModelToJson(GenderModel data) => json.encode(data.toJson());

class GenderModel {
  final int count;
  final String name;
  final String gender;
  final int probability;

  GenderModel({
    required this.count,
    required this.name,
    required this.gender,
    required this.probability,
  });

  factory GenderModel.fromJson(Map<String, dynamic> json) => GenderModel(
        count: json["count"],
        name: json["name"],
        gender: json["gender"],
        probability: json["probability"],
      );

  Map<String, dynamic> toJson() => {
        "count": count,
        "name": name,
        "gender": gender,
        "probability": probability,
      };
}
