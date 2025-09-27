# 🌟 POV+ - Citations Inspirantes

> **"Inspirez-vous chaque jour"** - Une application moderne de citations avec une expérience utilisateur premium

[![Flutter](https://img.shields.io/badge/Flutter-3.9.2-blue.svg)](https://flutter.dev/)
[![Firebase](https://img.shields.io/badge/Firebase-Enabled-orange.svg)](https://firebase.google.com/)
[![License](https://img.shields.io/badge/License-Private-red.svg)]()

## 📱 Aperçu de l'Application

POV+ est une application mobile Flutter qui révolutionne la façon dont vous découvrez et partagez des citations inspirantes. Avec son design premium et ses animations fluides, elle offre une expérience immersive unique.

### ✨ Fonctionnalités Principales

#### 🎨 **Interface Premium**
- **Design Full Black** avec gradients radiaux subtils
- **Thème Adaptatif** - Mode clair/sombre automatique
- **Animations Avancées** - Transitions fluides et engageantes
- **UI Moderne** - Cartes élégantes avec effets de profondeur

#### 📖 **Expérience Stories**
- **Mode Stories** - Navigation style Instagram/Snapchat
- **Bulles Interactives** - Catégories en cercles colorés
- **Timer Automatique** - 5 secondes par citation
- **Navigation Intuitive** - Tap gauche/droite ou swipe

#### 🎭 **Sélection par Humeur** (Innovation)
- **MoodCards Interactives** - 6 humeurs avec gradients vibrants
- **Animations Élastiques** - Effets de flottement continus
- **Sélection Visuelle** - Glow et scale sur interaction
- Humeurs : Rire 😄, Méditation 🧘, Motivation 🔥, Amour ❤️, Inspiration ✨, Sérénité 🌿

#### 💝 **Système de Réactions**
- **Like Simple** - Cœur rouge avec compteur
- **Partage Social** - Partage instantané des citations
- **Interface Familière** - Design Material standard

#### 🔐 **Authentification Moderne**
- **Firebase Auth** - Connexion sécurisée
- **Design Premium** - Champs avec gradients et ombres
- **Validation Avancée** - Feedback en temps réel
- **Feedback Haptique** - Vibrations tactiles

#### 📝 **Ajout de Citations**
- **Interface Non-Formulaire** - Design app premium
- **Overlay de Succès** - Animation élastique immersive
- **Auto-nettoyage** - Formulaire réinitialisé automatiquement
- **Validation Intégrée** - Messages d'erreur stylisés

## 🏗️ Architecture Technique

### Clean Architecture
```
lib/
├── core/                    # Utilitaires et configurations
│   ├── errors/             # Gestion d'erreurs typées
│   ├── network/            # Vérification connectivité
│   └── use_cases/          # Interface use case générique
├── domain/                 # Logique métier
│   ├── entities/           # Entités (User, Quote)
│   ├── repositories/       # Interfaces repositories
│   └── use_cases/          # Cas d'usage métier
├── data/                   # Sources de données
│   ├── models/             # Modèles de données
│   ├── data_sources/       # Sources Firebase
│   └── repositories/       # Implémentations repositories
├── presentation/           # Interface utilisateur
│   ├── bloc/               # Gestion d'état BLoC
│   ├── pages/              # Pages de l'application
│   └── widgets/            # Composants réutilisables
└── features/               # Features modulaires
    └── auth/               # Module d'authentification
```

### 🛠️ Stack Technique

#### **Frontend**
- **Flutter 3.9.2** - Framework UI multiplateforme
- **Dart** - Langage de programmation
- **Material Design** - Système de design Google

#### **State Management**
- **Flutter BLoC** - Gestion d'état réactive
- **Equatable** - Comparaisons d'objets optimisées
- **Provider** - Injection de dépendances

#### **Backend & Services**
- **Firebase Core** - Infrastructure backend
- **Firebase Auth** - Authentification utilisateurs
- **Dartz** - Programmation fonctionnelle (Either)

#### **UI/UX**
- **Heroicons** - Icônes modernes
- **Flutter SVG** - Support des icônes vectorielles
- **Dropdown Button 2** - Composants avancés
- **Shared Preferences** - Stockage local

#### **Architecture**
- **Clean Architecture** - Séparation des responsabilités
- **SOLID Principles** - Code maintenable et testable
- **Dependency Injection** - Découplage des composants

## 🚀 Installation et Configuration

### Prérequis
- Flutter SDK 3.9.2+
- Dart SDK
- Android Studio / VS Code
- Compte Firebase (pour l'authentification)

### Installation

1. **Cloner le repository**
```bash
git clone [repository-url]
cd povplus1
```

2. **Installer les dépendances**
```bash
flutter pub get
```

3. **Configuration Firebase**
```bash
# Configurer Firebase pour votre projet
# Suivre la documentation Firebase pour Flutter
```

4. **Lancer l'application**
```bash
flutter run
```

## 📦 Dépendances Principales

```yaml
dependencies:
  flutter_bloc: ^8.1.6          # Gestion d'état
  firebase_core: ^3.15.2        # Firebase
  firebase_auth: ^5.7.0         # Authentification
  equatable: ^2.0.5             # Comparaisons objets
  dartz: ^0.10.1                # Programmation fonctionnelle
  provider: ^6.1.1              # Injection dépendances
  shared_preferences: ^2.2.2    # Stockage local
  flutter_svg: ^2.0.7           # Support SVG
  heroicons: ^0.9.0             # Icônes
  dropdown_button2: ^2.3.9      # Composants UI
```

## 🎨 Design System

### Palette de Couleurs
- **Fond Principal** : Noir pur (#000000)
- **Accent Principal** : Violet (#6C5CE7)
- **Accent Secondaire** : Violet foncé (#5A4FCF)
- **Succès** : Vert (#4CAF50)
- **Erreur** : Rouge corail (#FF6B6B)
- **Texte** : Blanc avec opacités variables

### Animations
- **FadeTransition** - Entrée de page (1200ms)
- **SlideTransition** - Offset vertical (1000ms)
- **ScaleTransition** - Interactions boutons (200ms)
- **Elastic Curves** - Animations de succès (800ms)

## 📱 Captures d'Écran

*[Ajoutez ici des captures d'écran de votre application]*

## 🔄 Roadmap

### Version 1.1
- [ ] Mode hors ligne
- [ ] Citations favorites
- [ ] Notifications quotidiennes
- [ ] Partage sur réseaux sociaux

### Version 1.2
- [ ] Citations audio
- [ ] Thèmes personnalisés
- [ ] Widget home screen
- [ ] Synchronisation cloud

## 🤝 Contribution

Les contributions sont les bienvenues ! Veuillez suivre ces étapes :

1. Fork le projet
2. Créer une branche feature (`git checkout -b feature/AmazingFeature`)
3. Commit vos changements (`git commit -m 'Add some AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

## 📄 Licence

Ce projet est sous licence privée. Tous droits réservés.

## 👨‍💻 Auteur

***MAYLEM** Développeur Principal

---

<div align="center">
  <strong>Fait avec ❤️ et Flutter</strong>
  <br>
  <em>"Chaque ligne de code est une citation en devenir"</em>
</div>
