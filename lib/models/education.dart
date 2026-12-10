/// Informations académiques : établissement, formation, diplôme, période.
class Education {
  String establishment;
  String program;
  String diploma;
  String period;

  Education({
    required this.establishment,
    required this.program,
    required this.diploma,
    required this.period,
  });

  factory Education.fromJson(Map<String, dynamic> json) {
    return Education(
      establishment: json['establishment'],
      program: json['program'],
      diploma: json['diploma'],
      period: json['period'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'establishment': establishment,
      'program': program,
      'diploma': diploma,
      'period': period,
    };
  }
}
