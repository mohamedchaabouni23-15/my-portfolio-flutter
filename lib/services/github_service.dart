import 'dart:convert'; // jsonDecode
import 'package:http/http.dart' as http;
import '../models/github_repo.dart';

/// Service qui appelle l'API REST publique de GitHub (comme WeatherService, Atelier 7).
class GithubService {
  /// Récupère les dépôts publics d'un utilisateur, du plus récent au plus ancien.
  Future<List<GithubRepo>> getRepos(String login) async {
    final url = Uri.parse(
      'https://api.github.com/users/$login/repos?sort=updated',
    );
    // Sans Internet, http.get lève une exception : le FutureBuilder l'affiche.
    final response = await http.get(url);

    if (response.statusCode == 200) {
      // Texte JSON -> List de Map -> List<GithubRepo>
      final List data = jsonDecode(response.body);
      return data.map((r) => GithubRepo.fromJson(r)).toList();
    }
    // 404 = identifiant inconnu, 403 = trop de requêtes...
    throw Exception('Erreur ${response.statusCode}');
  }
}
