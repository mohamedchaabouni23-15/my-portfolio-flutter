import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_portfolio/models/github_repo.dart';
import 'package:my_portfolio/models/student.dart';

/// Tests des models : le JSON est bien lu, puis réécrit sans perte.
void main() {
  test('portfolios.json -> List<Student> -> JSON -> Student identique', () {
    final text = File('assets/data/portfolios.json').readAsStringSync();
    final List data = jsonDecode(text);
    final students = data.map((s) => Student.fromJson(s)).toList();

    expect(students.length, 2);
    for (final student in students) {
      // toJson puis fromJson doit redonner les mêmes données (persistance).
      final copy = Student.fromJson(jsonDecode(jsonEncode(student.toJson())));
      expect(copy.toJson(), student.toJson());
    }
  });

  test('GithubRepo.fromJson remplace les null par du texte vide', () {
    final repo = GithubRepo.fromJson({
      'name': 'demo',
      'description': null,
      'language': null,
      'stargazers_count': 3,
      'forks_count': 1,
      'html_url': 'https://github.com/demo/demo',
    });
    expect(repo.description, '');
    expect(repo.language, '');
    expect(repo.stars, 3);
  });
}
