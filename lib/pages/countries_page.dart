import 'package:flutter/material.dart';
import '../services/country_service.dart';
import '../models/country.dart';
import 'country_detail_page.dart';

class CountriesPage extends StatefulWidget {
  @override
  _CountriesPageState createState() => _CountriesPageState();
}

class _CountriesPageState extends State<CountriesPage> {
  late Future<List<Country>> futureCountries;

  @override
  void initState() {
    super.initState();
    futureCountries = CountryService.loadCountries();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Liste des Pays"),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              child: Icon(Icons.public, size: 80),
            ),
            ListTile(
              title: Text("Accueil"),
              onTap: () => Navigator.pushNamed(context, '/'),
            ),
            ListTile(
              title: Text("À propos"),
              onTap: () => Navigator.pushNamed(context, '/about'),
            ),
            ListTile(
              title: Text("Quitter"),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      body: FutureBuilder(
        future: futureCountries,
        builder: (context, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
          final countries = snapshot.data!;

          return ListView.builder(
            itemCount: countries.length,
            itemBuilder: (_, i) {
              final country = countries[i];
              return ListTile(
                leading: Image.asset("assets/images/flags/${country.name}.png", width: 40),
                title: Text(country.name),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CountryDetailPage(country: country),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
