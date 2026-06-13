import '../../domain/entity/char.dart';

class CharModel extends Char {
  const CharModel({
    required super.name,
    required super.nickname,
    required super.house,
    required super.actor,
    required super.children,
    required super.image,
    required super.birthdate,
  });

  factory CharModel.fromJson(Map<String, dynamic> json) {
    return CharModel(
      name: json['fullName'] ?? 'No name',
      nickname: json['nickname'] ?? 'No nickname',
      house: json['hogwartsHouse'] ?? 'No house',
      actor: json['interpretedBy'] ?? 'No actor',
      children: List<String>.from(json['children'] ?? []),
      image: json['image'] ?? '',
      birthdate: json['birthdate'] ?? 'No birthdate',
    );
  }
}
