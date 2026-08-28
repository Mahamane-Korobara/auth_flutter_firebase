# Auth Flutter + Firebase

Application **Flutter** d'authentification adossée à **Firebase** : inscription, connexion et déconnexion, avec profils stockés dans **Cloud Firestore**.

## Fonctionnalités

- **Inscription / connexion** par e-mail et mot de passe (Firebase Auth).
- Écrans dédiés : `login_screen`, `register_screen`, `home_screen`.
- Architecture propre : `controllers/` (login, register), `services/auth_service.dart`, widgets réutilisables (`custom_input`, `custom_button`).
- **Cloud Firestore** pour les données utilisateur.

## Stack

Flutter · Dart · Firebase Auth · Cloud Firestore

## Démarrage

```bash
flutter pub get
# Configurer Firebase (fichier firebase_options.dart déjà présent via FlutterFire CLI)
flutter run
```

> Nécessite un projet Firebase configuré (Auth e-mail/mot de passe activée + Firestore).

---

## 👤 Auteur

Développé par **Mahamane Korobara**, développeur full-stack.

- 🌐 Portfolio & blog technique : **[sahelstack.tech](https://www.sahelstack.tech)**
- 💼 GitHub : [@Mahamane-Korobara](https://github.com/Mahamane-Korobara)
