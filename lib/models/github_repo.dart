/// Un dépôt GitHub, reçu de l'API REST (lecture seule).
class GithubRepo {
  final String name;
  final String description;
  final String language;
  final int stars;
  final int forks;
  final String url; // lien du dépôt sur github.com

  const GithubRepo({
    required this.name,
    required this.description,
    required this.language,
    required this.stars,
    required this.forks,
    required this.url,
  });

  /// JSON de l'API -> objet Dart. On garde seulement les champs utiles.
  factory GithubRepo.fromJson(Map<String, dynamic> json) {
    return GithubRepo(
      name: json['name'],
      // L'API renvoie null si le dépôt n'a pas de description ou de langage.
      description: json['description'] ?? '',
      language: json['language'] ?? '',
      stars: json['stargazers_count'],
      forks: json['forks_count'],
      url: json['html_url'],
    );
  }
}
