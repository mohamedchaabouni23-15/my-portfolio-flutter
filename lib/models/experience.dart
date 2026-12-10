/// Une expérience : stage, club, compétition...
class Experience {
  final String role;
  final String organization;
  final String period;
  final String description;

  const Experience({
    required this.role,
    required this.organization,
    required this.period,
    required this.description,
  });

  factory Experience.fromJson(Map<String, dynamic> json) {
    return Experience(
      role: json['role'],
      organization: json['organization'],
      period: json['period'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'role': role,
      'organization': organization,
      'period': period,
      'description': description,
    };
  }
}
