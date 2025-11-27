Here is a **complete, clean, professional README.md** for your Flutter app **Atlas Géographique**.
You can copy–paste it directly into your GitHub repo.

---

# 🌍 Atlas Géographique — Flutter App

Une application mobile Flutter présentant un **atlas géographique interactif**, permettant de consulter les informations de différents pays du monde.
Ce projet a été réalisé dans le cadre d’un devoir encadré par **l’enseignant : Wahid Hamdi**.

---

## 📱 Aperçu du Projet

L'application contient :

* Une **page d’accueil**
* Une **liste interactive des pays**
* Une **page détaillée pour chaque pays**
* Un **menu latéral (Drawer)**
* Une **architecture propre + données JSON + assets drapeaux**

---

## 🚀 Fonctionnalités

### ✔ Page d’accueil (WelcomePage)

* AppBar avec titre **Atlas Géographique**
* Image de bienvenue
* Texte d’introduction
* Bouton **Entrer / Explorer** → navigue vers la liste des pays

### ✔ Page principale (CountriesPage)

* AppBar "Liste des Pays"
* Drawer contenant :

  * Accueil
  * À propos
  * Quitter
* Chargement des données depuis `assets/data/countries.json`
* Liste des pays sous forme de **ListTiles cliquables** :

  * Nom du pays
  * Miniature du drapeau
  * Navigation vers la page détail

### ✔ Page détail (CountryDetailPage)

* Drapeau en grand format
* Informations du pays :

  * Capitale
  * Population
  * Superficie
  * Langue officielle

---

## 📂 Arborescence du Projet

```
atlas_geo_PRENOM/
│
├── assets/
│   ├── images/
│   │   ├── welcome.png
│   │   └── flags/
│   │       ├── france.png
│   │       ├── tunisie.png
│   │       ├── italie.png
│   │       └── ...
│   └── data/
│       └── countries.json
│
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── country.dart
│   ├── pages/
│   │   ├── welcome_page.dart
│   │   ├── countries_page.dart
│   │   ├── country_detail_page.dart
│   │   └── about_page.dart
│   └── services/
│       └── country_service.dart
│
└── pubspec.yaml
```

---

## 🛠 Dépendances

Dans `pubspec.yaml` :

```yaml
flutter:
  uses-material-design: true
  assets:
    - assets/images/
    - assets/images/flags/
    - assets/data/countries.json
```

---

## 📄 Format des données (countries.json)

Exemple :

```json
{
  "nom": "France",
  "capitale": "Paris",
  "population": "67 millions",
  "superficie": "643 801 km²",
  "langues": "Français",
  "flag": "france"
}
```

---

## 💾 Chargement des données

La classe `CountryService` charge les données JSON :

```dart
Future<List<Country>> loadCountries()
```

---

## 🧱 Modèle de données

`models/country.dart` :

```dart
class Country {
  final String name;
  final String capital;
  final String population;
  final String area;
  final String language;
  final String flag;

  Country.fromJson(Map<String, dynamic> json)
      : name = json['nom'],
        capital = json['capitale'],
        population = json['population'],
        area = json['superficie'],
        language = json['langues'],
        flag = json['flag'];
}
```

---

## ▶️ Exécuter le projet

Assurez-vous d’avoir Flutter installé.

### 1️⃣ Installer les dépendances

```sh
flutter pub get
```

### 2️⃣ Lancer l’application

```sh
flutter run
```

---

## 👤 Auteur

**Nom : *Votre Prénom***
Projet réalisé sous la supervision de **Wahid Hamdi**

---

## 📚 Licence

Ce projet est réalisé uniquement dans un **but pédagogique**.

---

If you want, I can also generate:

✔ A professional GitHub description
✔ Badges (Flutter version, platform, license)
✔ Screenshots section with placeholders

Just tell me!
