import 'package:flutter/material.dart';
import '../models/country.dart';

class CountryDetailPage extends StatelessWidget {
  final Country country;

  CountryDetailPage({required this.country});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(country.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                "assets/images/flags/${country.flag}",
                width: 180,
              ),
            ),
            SizedBox(height: 20),
            Text("Capitale : ${country.capital}", style: infoStyle()),
            Text("Population : ${country.population}", style: infoStyle()),
            Text("Superficie : ${country.area}", style: infoStyle()),
            Text("Langue officielle : ${country.language}", style: infoStyle()),
          ],
        ),
      ),
    );
  }

  TextStyle infoStyle() => TextStyle(fontSize: 18, height: 1.8);
}