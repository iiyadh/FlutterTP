import 'package:flutter/material.dart';
import 'pages/welcome_page.dart';
import 'pages/countries_page.dart';
import 'pages/country_detail_page.dart';
import 'pages/about_page.dart';

void main() {
  runApp(AtlasGeoApp());
}

class AtlasGeoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Atlas Géographique",
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (_) => WelcomePage(),
        '/countries': (_) => CountriesPage(),
        '/about': (_) => AboutPage(),
      },
    );
  }
}