/// Une compétence, ex. « Flutter » dans la catégorie « mobileDesktop ».
class Skill {
  String name;
  String category;

  Skill({required this.name, required this.category});

  /// JSON -> objet Dart (lecture).
  factory Skill.fromJson(Map<String, dynamic> json) {
    return Skill(name: json['name'], category: json['category']);
  }

  /// Objet Dart -> JSON (sauvegarde).
  Map<String, dynamic> toJson() {
    return {'name': name, 'category': category};
  }
}
