import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/country.dart';

class CountryService {
  static Future<List<Country>> loadCountries() async {
    final data = await rootBundle.loadString('assets/data/countries.json');
    final List<dynamic> jsonResult = json.decode(data);
    return jsonResult.map((c) => Country.fromJson(c)).toList();
  }
}
