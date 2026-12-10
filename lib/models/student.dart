import 'education.dart';
import 'experience.dart';
import 'project.dart';
import 'skill.dart';

/// Tout le portfolio d'UN étudiant.
/// C'est cet objet qu'on donnera au "template" PortfolioPage :
/// même page, données différentes (Yessine ou Mohamed).
class Student {
  final String id; // 'yessine' ou 'mohamed' (ne change jamais)
  String fullName;
  String title;
  String bio;
  String email;
  String phone;
  String city;
  String githubLogin; // utilisé pour l'API GitHub (étape 9)
  String linkedinUrl;
  String photoAsset; // '' si pas de photo -> on affichera les initiales
  int accentIndex; // couleur personnelle (étape 8)
  List<Education> educations;
  List<Experience> experiences;
  List<Skill> skills;
  List<Project> projects;

  Student({
    required this.id,
    required this.fullName,
    required this.title,
    required this.bio,
    required this.email,
    required this.phone,
    required this.city,
    required this.githubLogin,
    required this.linkedinUrl,
    required this.photoAsset,
    required this.accentIndex,
    required this.educations,
    required this.experiences,
    required this.skills,
    required this.projects,
  });

  /// Prénom d'usage = avant-dernier mot.
  /// "Mouhamed Yessine Louati" -> "Yessine"
  String get firstName {
    final words = fullName.split(' ');
    if (words.length < 2) return fullName;
    return words[words.length - 2];
  }

  /// Initiales des 2 derniers mots : "Mohamed Chaabouni" -> "MC".
  /// Affichées quand il n'y a pas de photo.
  String get initials {
    final words = fullName.split(' ');
    if (words.length < 2) return fullName[0];
    return words[words.length - 2][0] + words[words.length - 1][0];
  }

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'],
      fullName: json['fullName'],
      title: json['title'],
      bio: json['bio'],
      email: json['email'],
      phone: json['phone'],
      city: json['city'],
      githubLogin: json['githubLogin'] ?? '',
      linkedinUrl: json['linkedinUrl'] ?? '',
      photoAsset: json['photoAsset'] ?? '',
      accentIndex: json['accentIndex'] ?? 0,
      // Un objet JSON imbriqué -> on appelle le fromJson de son model.
      educations: (json['educations'] ?? [json['education']])
          .map<Education>((e) => Education.fromJson(e))
          .toList(),
      // Une liste JSON -> map() transforme chaque élément en objet (cours : map()).
      experiences: (json['experiences'] as List)
          .map((e) => Experience.fromJson(e))
          .toList(),
      skills: (json['skills'] as List).map((s) => Skill.fromJson(s)).toList(),
      projects: (json['projects'] as List)
          .map((p) => Project.fromJson(p))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'title': title,
      'bio': bio,
      'email': email,
      'phone': phone,
      'city': city,
      'githubLogin': githubLogin,
      'linkedinUrl': linkedinUrl,
      'photoAsset': photoAsset,
      'accentIndex': accentIndex,
      'educations': educations.map((e) => e.toJson()).toList(),
      // Chaque objet de la liste redevient une Map.
      'experiences': experiences.map((e) => e.toJson()).toList(),
      'skills': skills.map((s) => s.toJson()).toList(),
      'projects': projects.map((p) => p.toJson()).toList(),
    };
  }
}
