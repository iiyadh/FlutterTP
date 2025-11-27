class Country {
  final String name;
  final String capital;
  final String population;
  final String area;
  final String language;
  final String flag;

  Country({
    required this.name,
    required this.capital,
    required this.population,
    required this.area,
    required this.language,
    required this.flag,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      name: json['name'],
      capital: json['capital'],
      population: json['population'],
      area: json['area'],
      language: json['language'],
      flag: json['flag'],
    );
  }
}
