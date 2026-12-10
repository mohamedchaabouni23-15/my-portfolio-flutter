/// Un projet réalisé par l'étudiant.
class Project {
  String title;
  String description;
  List<String> technologies; // ex. ['Python', 'Flask']
  int year;
  String link; // '' si pas de lien GitHub
  bool inProgress; // true = badge « En cours »

  Project({
    required this.title,
    required this.description,
    required this.technologies,
    required this.year,
    this.link = '',
    this.inProgress = false,
  });

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      title: json['title'],
      description: json['description'],
      // Le JSON donne une List<dynamic> : on la convertit en List<String>.
      technologies: List<String>.from(json['technologies']),
      year: json['year'],
      link: json['link'] ?? '', // ?? = valeur si null
      inProgress: json['inProgress'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'technologies': technologies,
      'year': year,
      'link': link,
      'inProgress': inProgress,
    };
  }
}
