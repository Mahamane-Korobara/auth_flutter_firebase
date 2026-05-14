# 📚 Documentation Complète - Guide pour Débutants

## Table des matières

1. [Introduction à votre application](#introduction)
2. [Fichier main.dart](#fichier-maindart)
3. [Fichier login_screen.dart](#fichier-login_screendart)
4. [Fichier login_controller.dart](#fichier-login_controllerdart)
5. [Fichier register_screen.dart](#fichier-register_screendart)
6. [Fichier register_controller.dart](#fichier-register_controllerdart)
7. [Widgets réutilisables](#widgets-réutilisables)
8. [Concepts clés à comprendre](#concepts-clés)
9. [Comment fonctionne l'application](#comment-fonctionne-lapplication)

---

## Introduction à votre application

Vous avez une **application mobile Flutter** qui contient deux fichiers principaux :

- **main.dart** : Le point d'entrée de l'application (comme la porte d'entrée)
- **login_screen.dart** : L'écran de connexion que les utilisateurs verront

Cette documentation vous explique comment tout fonctionne ensemble.

---

## Fichier main.dart

### 📄 Fichier complet

```dart
import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const LoginPage());
  }
}
```

### 🔍 Explication ligne par ligne

#### 1️⃣ **Ligne 1 et 2 : Les imports**

```dart
import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
```

- **`import`** = "importer" ou "charger"
- **`package:flutter/material.dart`** = Les composants visuels de base de Flutter (boutons, textes, etc.)
- **`screens/login_screen.dart`** = On charge notre écran de connexion depuis le dossier `screens`

💡 **Analogie** : C'est comme dire "J'ai besoin des briques (Material) et de mes plans de construction (LoginPage)"

#### 2️⃣ **Ligne 4 et 5 : La fonction principale**

```dart
void main() {
  runApp(const MyApp());
}
```

- **`void main()`** = La fonction principale qui démarre quand l'app lance
- **`runApp()`** = Lance l'application
- **`const MyApp()`** = Crée un objet MyApp (c'est notre app)

💡 **Analogie** : C'est comme appuyer sur le bouton "Démarrer" d'un ordinateur

#### 3️⃣ **Ligne 7 à 9 : Création de la classe MyApp**

```dart
class MyApp extends StatelessWidget {
  const MyApp({super.key});
```

- **`class MyApp`** = On crée une nouvelle classe appelée "MyApp"
- **`extends StatelessWidget`** = Notre app est un "Widget sans état" (simple, sans données qui changent)
- **`const MyApp({super.key})`** = Le constructeur (la façon de créer MyApp)

💡 **Analogie** : Une classe est comme un plan pour fabriquer quelque chose. Un StatelessWidget est un objet visuel qui ne change pas.

#### 4️⃣ **Ligne 11 à 15 : Construire l'interface**

```dart
@override
Widget build(BuildContext context) {
  return MaterialApp(home: const LoginPage());
}
```

- **`@override`** = On remplace une méthode existante
- **`Widget build()`** = Construit l'interface visuelle
- **`MaterialApp`** = L'application utilise le style Material Design (moderne, professionnel)
- **`home: const LoginPage()`** = La page d'accueil affiche notre LoginPage

💡 **Analogie** : C'est comme décorer votre maison. MaterialApp est votre thème de décoration, et LoginPage est la première pièce que les visiteurs verront.

---

## Fichier login_screen.dart (Version 2.0 - Améliorée)

### 📄 Fichier complet

```dart
import 'package:flutter/material.dart';
import 'package:my_app/controllers/login_controller.dart';
import 'package:my_app/widgets/custom_input.dart';
import 'package:my_app/screens/register_screen.dart';
import 'package:my_app/widgets/custom_button.dart';
import 'package:flutter/gestures.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final LoginController loginController = LoginController();

  String emailError = '';
  String passwordError = '';

  @override
  void dispose() {
    loginController.dispose();
    super.dispose();
  }

  void handleLogin() {
    final errors = loginController.login();

    setState(() {
      emailError = errors['email'] ?? '';
      passwordError = errors['password'] ?? '';
    });

    if (errors.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Connexion réussie")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),

              const Text(
                'Connectez-vous pour continuer',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 30),

              CustomInput(
                label: "Email",
                controller: loginController.emailController,
                keyboardType: TextInputType.emailAddress,
                autocorrect: false,
              ),

              if (emailError.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    emailError,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),

              const SizedBox(height: 20),

              CustomInput(
                label: "Mot de passe",
                controller: loginController.passwordController,
                obscureText: true,
              ),

              if (passwordError.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    passwordError,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),

              const SizedBox(height: 30),

              CustomButton(text: "Se connecter", onPressed: handleLogin),
              const SizedBox(height: 30),

              Center(
                child: RichText(
                  text: TextSpan(
                    text: "Je n'ai pas de compte 🤨 ",
                    style: const TextStyle(color: Colors.black),
                    children: [
                      TextSpan(
                        text: "Dans ce cas je le créé",
                        style: const TextStyle(
                          color: Color.fromARGB(255, 135, 47, 194),
                          fontWeight: FontWeight.bold,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => RegisterPage(),
                              ),
                            );
                          },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

### 🔍 Explication détaillée

#### 🔄 **Changement majeur : StatelessWidget → StatefulWidget**

**Avant (simple) :**

```dart
class LoginPage extends StatelessWidget {
```

**Après (dynamique) :**

```dart
class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
```

**Pourquoi ce changement ?**

- **StatelessWidget** = Un widget immutable, ne change jamais (comme une photo)
- **StatefulWidget** = Un widget mutable, peut changer (comme une vidéo)

Nous avons besoin d'un **StatefulWidget** car :

- L'écran affiche/masque des messages d'erreur (qui changent)
- Les données de l'utilisateur changent au fur et à mesure qu'il tape
- Nous avons besoin de `setState()` pour mettre à jour l'affichage

💡 **Analogie** : C'est comme un écran de cinéma qui affiche différentes scènes selon les actions des spectateurs.

---

#### 1️⃣ **Imports (Lignes 1-6)**

```dart
import 'package:flutter/material.dart';
import 'package:my_app/controllers/login_controller.dart';
import 'package:my_app/widgets/custom_input.dart';
import 'package:my_app/screens/register_screen.dart';
import 'package:my_app/widgets/custom_button.dart';
import 'package:flutter/gestures.dart';
```

On importe tous les fichiers nécessaires :

- **login_controller** = Gère la validation et la logique de connexion
- **custom_input** = Champ de saisie réutilisable (Email et Mot de passe)
- **custom_button** = Bouton réutilisable
- **register_screen** = Page d'inscription
- **gestures** = Pour détecter les gestes/clics sur le texte

**Pourquoi ?** Cela suit le principe **DRY** (Don't Repeat Yourself = Ne pas répéter le code)

---

#### 2️⃣ **Initialiser le Controller (Lignes 15-17)**

```dart
final LoginController loginController = LoginController();

String emailError = '';
String passwordError = '';
```

**Explication :**

- **loginController** = Objet qui gère la validation de l'email et du mot de passe pour la connexion
- **emailError** = Variable pour stocker l'erreur d'email à afficher
- **passwordError** = Variable pour stocker l'erreur de mot de passe à afficher

**Pourquoi ?** Nous séparons la **logique** (validation) de la **présentation** (interface)

💡 **Analogie** : loginController est comme un formulaire que quelqu'un remplissait, et emailError/passwordError sont comme les notes d'erreur sur le formulaire.

---

#### 3️⃣ **Fonction dispose (Lignes 19-24)**

```dart
@override
void dispose() {
  loginController.dispose();
  super.dispose();
}
```

**Qu'est-ce que dispose() ?**

- S'exécute quand on quitte l'écran
- Libère la mémoire (nettoie les ressources)

**Pourquoi loginController.dispose() ?**

- Les TextEditingControllers utilisent la mémoire
- Si on ne les libère pas, on gaspille les ressources

💡 **Analogie** : C'est comme éteindre la lumière et fermer la porte quand on sort d'une pièce.

---

#### 4️⃣ **Fonction handleLogin (Lignes 26-38)**

```dart
void handleLogin() {
  final errors = loginController.login();

  setState(() {
    emailError = errors['email'] ?? '';
    passwordError = errors['password'] ?? '';
  });

  if (errors.isEmpty) {
    ScaffoldMessenger.of(context)
      .showSnackBar(const SnackBar(content: Text("Connexion réussie")));
  }
}
```

**Étape par étape :**

**Ligne 1 : Appel de la validation**

```dart
final errors = loginController.login();
```

- Appelle la fonction `login()` du controller
- Récupère un dictionnaire avec les erreurs (vide si pas d'erreurs)

**Ligne 3 : setState() - Mettre à jour l'interface**

```dart
setState(() {
  emailError = errors['email'] ?? '';
  passwordError = errors['password'] ?? '';
});
```

- **setState()** = Dit à Flutter "quelque chose a changé, rafraîchis l'écran"
- **errors['email'] ?? ''** = Si la clé 'email' existe, use sa valeur, sinon utilise ''
- Flutter met à jour l'affichage avec les nouvelles erreurs

**Ligne 8 : Vérifier s'il y a des erreurs**

```dart
if (errors.isEmpty) {
  ScaffoldMessenger.of(context)
    .showSnackBar(const SnackBar(content: Text("Connexion réussie")));
}
```

- Si `errors` est vide (pas d'erreurs), la connexion est valide
- **SnackBar** = Notification qui apparaît en bas de l'écran
- Affiche "Connexion réussie"

**Pourquoi cette structure ?**

- On valide d'abord
- On affiche les erreurs (s'il y en a)
- On affiche un succès (si pas d'erreurs)

---

#### 5️⃣ **Titre avec style (Ligne 59-60)**

```dart
const Text(
  'Connectez-vous pour continuer',
  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
),
```

- **fontSize: 22** = Taille du texte
- **fontWeight: FontWeight.bold** = Texte en gras
- Plus attrayant que le texte normal

---

#### 6️⃣ **Champs CustomInput (Lignes 64-73 et 77-81)**

```dart
CustomInput(
  label: "Email",
  controller: loginController.emailController,
  keyboardType: TextInputType.emailAddress,
  autocorrect: false,
),

if (emailError.isNotEmpty)
  Padding(
    padding: const EdgeInsets.only(top: 6),
    child: Text(
      emailError,
      style: const TextStyle(color: Colors.red),
    ),
  ),
```

**Pourquoi CustomInput au lieu de TextFormField direct ?**

- Code réutilisable (utilisé pour Email ET Mot de passe)
- Plus facile à modifier (une seule place)
- Interface cohérente

**Explication des paramètres :**

- **controller** = Récupère ce que l'utilisateur tape
- **keyboardType: TextInputType.emailAddress** = Clavier optimisé pour email (affiche @ par défaut)
- **autocorrect: false** = Ne pas corriger automatiquement les emails
- **obscureText: true** (pour le mot de passe) = Cache les caractères

**Affichage de l'erreur :**

- **if (emailError.isNotEmpty)** = Affiche l'erreur seulement si elle existe
- Texte en rouge pour alerter l'utilisateur
- Pas de texte d'erreur vide qui prend de la place

---

#### 7️⃣ **CustomButton (Ligne 87)**

```dart
CustomButton(text: "Se connecter", onPressed: handleLogin),
```

- **onPressed: handleLogin** = Quand on clique, appelle la fonction handleLogin
- Plus flexible qu'un ElevatedButton directement

---

#### 8️⃣ **Lien cliquable vers l'inscription (Lignes 91-114)**

```dart
Center(
  child: RichText(
    text: TextSpan(
      text: "Je n'ai pas de compte 🤨 ",
      style: const TextStyle(color: Colors.black),
      children: [
        TextSpan(
          text: "Dans ce cas je le créé",
          style: const TextStyle(
            color: Color.fromARGB(255, 135, 47, 194),
            fontWeight: FontWeight.bold,
          ),
          recognizer: TapGestureRecognizer()
            ..onTap = () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => RegisterPage(),
                ),
              );
            },
        ),
      ],
    ),
  ),
),
```

**Qu'est-ce que RichText ?**

- Un texte avec plusieurs styles différents
- Première partie : noire et normale
- "Dans ce cas je le créé" : violette et cliquable

**TapGestureRecognizer :**

- Détecte un clic sur une partie du texte
- **onTap** = Fonction à exécuter quand on clique

**Navigator.push() :**

- Navigue vers la RegisterPage
- Ajoute la nouvelle page "par-dessus" la page actuelle
- L'utilisateur peut revenir en arrière

---

## Fichier login_controller.dart (Nouveau)

### 📄 Fichier complet

```dart
import 'package:flutter/material.dart';

class LoginController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Map<String, String> login() {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    Map<String, String> errors = {};

    if (email.isEmpty) {
      errors["email"] = "Email requis";
    } else if (!validateEmail(email)) {
      errors["email"] = "Format email invalide";
    }

    if (password.isEmpty) {
      errors["password"] = "Mot de passe requis";
    } else if (!validatePassword(password)) {
      errors["password"] = "Min 6 caractères";
    }

    if (errors.isNotEmpty) {
      return errors;
    }

    print("Login OK : $email / $password");

    return {};
  }

  bool validateEmail(String email) {
    return email.contains("@");
  }

  bool validatePassword(String password) {
    return password.length >= 6;
  }

  void dispose() {
    emailController.dispose();
    passwordController.dispose();
  }
}
```

### 🔍 Explication détaillée

#### 📚 **C'est quoi un Controller ?**

Un **Controller** est un objet qui gère la **logique métier** (la logique de l'application) séparé de l'**interface visuelle**.

**Avantages :**

- Code plus organisé
- Logique réutilisable
- Facile à tester
- Respect du pattern MVC (Model-View-Controller)

💡 **Analogie** : Si votre application était un restaurant, le Controller serait la cuisine, et la UI serait la salle de restaurant.

---

#### 1️⃣ **Créer les TextEditingControllers (Lignes 3-4)**

```dart
final TextEditingController emailController = TextEditingController();
final TextEditingController passwordController = TextEditingController();
```

**Qu'est-ce qu'un TextEditingController ?**

- Objet qui gère un champ de texte
- Permet de **récupérer** le texte que l'utilisateur tape
- Permet de **modifier** ou **effacer** le texte du champ

**Pourquoi pas juste une variable String ?**

- String est statique (une photo)
- TextEditingController est dynamique (une vidéo)
- Il capte les changements en temps réel

---

#### 2️⃣ **Fonction login() - Valider et retourner les erreurs (Lignes 6-28)**

```dart
Map<String, String> login() {
  String email = emailController.text.trim();
  String password = passwordController.text.trim();

  Map<String, String> errors = {};

  if (email.isEmpty) {
    errors["email"] = "Email requis";
  } else if (!validateEmail(email)) {
    errors["email"] = "Format email invalide";
  }

  if (password.isEmpty) {
    errors["password"] = "Mot de passe requis";
  } else if (!validatePassword(password)) {
    errors["password"] = "Min 6 caractères";
  }

  if (errors.isNotEmpty) {
    return errors;
  }

  print("Login OK : $email / $password");

  return {};
}
```

**Étape par étape :**

**Ligne 1 : Récupérer le texte tapé**

```dart
String email = emailController.text.trim();
String password = passwordController.text.trim();
```

- **.text** = Récupère le texte du champ
- **.trim()** = Enlève les espaces au début et à la fin
- Exemple : " john@example.com " devient "john@example.com"

**Ligne 2 : Créer un dictionnaire pour les erreurs**

```dart
Map<String, String> errors = {};
```

- **Map** = Dictionnaire (clé → valeur)
- Clé = "email" ou "password"
- Valeur = message d'erreur
- Vide au début

**Ligne 3 : Vérifier l'email**

```dart
if (email.isEmpty) {
  errors["email"] = "Email requis";
} else if (!validateEmail(email)) {
  errors["email"] = "Format email invalide";
}
```

- Si email est vide → erreur "Email requis"
- Sinon si email invalide → erreur "Format email invalide"
- **!validateEmail()** = "NON valide" (le ! signifie "not")

**Ligne 4 : Vérifier le mot de passe**

```dart
if (password.isEmpty) {
  errors["password"] = "Mot de passe requis";
} else if (!validatePassword(password)) {
  errors["password"] = "Min 6 caractères";
}
```

- Même logique que l'email
- Minimum 6 caractères

**Ligne 5 : Retourner les erreurs ou succès**

```dart
if (errors.isNotEmpty) {
  return errors;  // Il y a des erreurs
}

print("Login OK : $email / $password");
return {};  // Pas d'erreurs (dictionnaire vide)
```

- Si des erreurs → les retourner au UI
- Sinon → afficher "Login OK" et retourner dictionnaire vide

---

#### 3️⃣ **Fonction validateEmail() (Lignes 30-32)**

```dart
bool validateEmail(String email) {
  return email.contains("@");
}
```

**Qu'est-ce qu'une validation simple ?**

- Vérifie que l'email contient un "@"
- **.contains("@")** = Retourne true si "@" est présent
- C'est une validation **basique** (une vraie vérification email est plus complexe)

**Pourquoi c'est ici et pas dans login() ?**

- **Réutilisabilité** : Peut être utilisée ailleurs
- **Clarté** : Le code est plus lisible
- **Maintenance** : Si on change la règle, une seule place à modifier

---

#### 4️⃣ **Fonction validatePassword() (Lignes 34-36)**

```dart
bool validatePassword(String password) {
  return password.length >= 6;
}
```

**Explication :**

- **.length** = Nombre de caractères
- **>= 6** = Minimum 6 caractères
- Retourne true si valide, false sinon

---

#### 5️⃣ **Fonction dispose() (Lignes 38-41)**

```dart
void dispose() {
  emailController.dispose();
  passwordController.dispose();
}
```

**Pourquoi dispose() ?**

- Les TextEditingControllers utilisent de la mémoire
- Quand on ne les utilise plus → libérer cette mémoire
- Sinon = fuite mémoire (memory leak)

**Comment est-ce utilisé ?**

- Dans le LoginPage, on l'appelle dans dispose() du State
- Quand on quitte la page → les controllers sont nettoyés

---

## Fichier register_controller.dart (Nouveau)

Ce fichier contient **exactement la même logique** que LoginController, mais avec **5 champs au lieu de 2**.

### 🎯 Qu'est-ce que RegisterController ?

**C'est une classe qui :**

- Gère 5 champs de texte : Prénom, Nom, Email, Mot de passe, Confirmation
- Valide l'email et le mot de passe
- Vérifie que les mots de passe correspondent
- Retourne les erreurs trouvées

### 📄 Fichier complet

```dart
import 'package:flutter/material.dart';

class RegisterController {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  Map<String, String> register() {
    String firstName = firstNameController.text.trim();
    String lastName = lastNameController.text.trim();
    String email = emailController.text.trim();
    String password = passwordController.text.trim();
    String confirmPassword = confirmPasswordController.text.trim();

    Map<String, String> errors = {};

    if (firstName.isEmpty) {
      errors["firstName"] = "Prénom requis";
    }

    if (lastName.isEmpty) {
      errors["lastName"] = "Nom requis";
    }

    if (email.isEmpty) {
      errors["email"] = "Email requis";
    } else if (!validateEmail(email)) {
      errors["email"] = "Format email invalide";
    }

    if (password.isEmpty) {
      errors["password"] = "Mot de passe requis";
    } else if (!validatePassword(password)) {
      errors["password"] = "Min 6 caractères";
    }

    if (confirmPassword.isEmpty) {
      errors["confirmPassword"] = "Confirmation requise";
    } else if (password != confirmPassword) {
      errors["confirmPassword"] = "Les mots de passe ne correspondent pas";
    }

    if (errors.isNotEmpty) {
      return errors;
    }

    print("Register OK : $firstName $lastName / $email / $password");
    return {};
  }

  bool validateEmail(String email) {
    return email.contains("@");
  }

  bool validatePassword(String password) {
    return password.length >= 6;
  }

  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
  }
}
```

### 📖 Explication détaillée

#### 1️⃣ **Les 5 TextEditingControllers (Lignes 4-8)**

```dart
final TextEditingController firstNameController = TextEditingController();
final TextEditingController lastNameController = TextEditingController();
final TextEditingController emailController = TextEditingController();
final TextEditingController passwordController = TextEditingController();
final TextEditingController confirmPasswordController =
    TextEditingController();
```

**Qu'est-ce que c'est ?**

- **firstNameController** = Capture le texte entré dans le champ Prénom
- **lastNameController** = Capture le texte entré dans le champ Nom
- **emailController** = Capture le texte entré dans le champ Email
- **passwordController** = Capture le texte entré dans le champ Mot de passe
- **confirmPasswordController** = Capture le texte entré dans la confirmation du mot de passe

**Pourquoi 5 controllers ?**

- Chaque champ a besoin de son propre controller
- Chaque controller = un point d'accès au texte du champ

#### 2️⃣ **Fonction register() (Lignes 10-48)**

C'est la **fonction principale** qui valide tous les champs.

**Récupération des valeurs (Lignes 11-15)**

```dart
String firstName = firstNameController.text.trim();
String lastName = lastNameController.text.trim();
String email = emailController.text.trim();
String password = passwordController.text.trim();
String confirmPassword = confirmPasswordController.text.trim();
```

- **.text** = Récupère le texte du controller
- **.trim()** = Enlève les espaces avant/après (ex: " email " → "email")

**Initialiser la Map d'erreurs (Ligne 17)**

```dart
Map<String, String> errors = {};
```

- C'est un dictionnaire vide au départ
- On ajoutera les erreurs trouvées dedans

**Validation du Prénom (Lignes 19-21)**

```dart
if (firstName.isEmpty) {
  errors["firstName"] = "Prénom requis";
}
```

- Si le prénom est vide → erreur "Prénom requis"

**Validation du Nom (Lignes 23-25)**

```dart
if (lastName.isEmpty) {
  errors["lastName"] = "Nom requis";
}
```

- Si le nom est vide → erreur "Nom requis"

**Validation de l'Email (Lignes 27-31)**

```dart
if (email.isEmpty) {
  errors["email"] = "Email requis";
} else if (!validateEmail(email)) {
  errors["email"] = "Format email invalide";
}
```

- Si email est vide → erreur "Email requis"
- Sinon si email invalide (pas de "@") → erreur "Format email invalide"

**Validation du Mot de passe (Lignes 33-37)**

```dart
if (password.isEmpty) {
  errors["password"] = "Mot de passe requis";
} else if (!validatePassword(password)) {
  errors["password"] = "Min 6 caractères";
}
```

- Si vide → erreur "Mot de passe requis"
- Sinon si < 6 caractères → erreur "Min 6 caractères"

**Validation de la Confirmation (Lignes 39-43) ⭐**

```dart
if (confirmPassword.isEmpty) {
  errors["confirmPassword"] = "Confirmation requise";
} else if (password != confirmPassword) {
  errors["confirmPassword"] = "Les mots de passe ne correspondent pas";
}
```

- Si vide → erreur "Confirmation requise"
- **Sinon si password != confirmPassword** → Les mots de passe ne correspondent pas
- **C'est la validation spécifique à Register** (n'existe pas dans Login)

**Retourner les erreurs (Lignes 45-46)**

```dart
if (errors.isNotEmpty) {
  return errors;
}
```

- Si des erreurs existent → les retourner
- Le RegisterPage va les afficher

**Succès (Ligne 48-50)**

```dart
print("Register OK : $firstName $lastName / $email / $password");
return {};
```

- Si pas d'erreurs → afficher un message de succès
- Retourner un dictionnaire vide (pas d'erreurs)

#### 3️⃣ **Fonction validateEmail() (Lignes 52-54)**

```dart
bool validateEmail(String email) {
  return email.contains("@");
}
```

**Explication :**

- Retourne true si l'email contient un "@"
- Sinon retourne false
- C'est la même que dans LoginController

#### 4️⃣ **Fonction validatePassword() (Lignes 56-58)**

```dart
bool validatePassword(String password) {
  return password.length >= 6;
}
```

**Explication :**

- Retourne true si le mot de passe a au minimum 6 caractères
- Sinon retourne false
- C'est la même que dans LoginController

#### 5️⃣ **Fonction dispose() (Lignes 60-65)**

```dart
void dispose() {
  firstNameController.dispose();
  lastNameController.dispose();
  emailController.dispose();
  passwordController.dispose();
  confirmPasswordController.dispose();
}
```

**Pourquoi ?**

- Nettoie les 5 controllers quand on n'en a plus besoin
- Libère la mémoire
- Évite les fuites mémoire

### 🔄 Différences avec LoginController

| Aspect                     | LoginController     | RegisterController                                        |
| -------------------------- | ------------------- | --------------------------------------------------------- |
| **Champs**                 | 2 (email, password) | 5 (firstName, lastName, email, password, confirmPassword) |
| **Validation spéciale**    | Aucune              | password == confirmPassword                               |
| **Validation d'existence** | email, password     | firstName, lastName, email, password, confirmPassword     |
| **Utilisation**            | LoginPage           | RegisterPage                                              |

### 💡 Analogie

**RegisterController est comme un formulaire d'inscription plus complet :**

```
Formulaire simpl (Login)          Formulaire complet (Register)
┌──────────────────┐              ┌──────────────────┐
│ Email: ___       │              │ Prénom: ___      │
│ Password: ___    │              │ Nom: ___         │
└──────────────────┘              │ Email: ___       │
                                  │ Password: ___    │
                                  │ Confirmer: ___   │
                                  └──────────────────┘
```

---

## Fichier custom_input.dart (Nouveau)

### 📄 Fichier complet

```dart
import 'package:flutter/material.dart';

class CustomInput extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final TextInputType keyboardType;
  final bool autocorrect;
  final bool obscureText;

  const CustomInput({
    super.key,
    required this.controller,
    required this.label,
    this.keyboardType = TextInputType.text,
    this.autocorrect = true,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      autocorrect: autocorrect,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(),
      ),
    );
  }
}
```

### 🔍 Explication détaillée

#### 📚 **C'est quoi un Widget réutilisable ?**

**CustomInput** est un **Widget composé** qui réutilise **TextFormField** avec une configuration particulière.

**Avantages :**

- **Code DRY** (Don't Repeat Yourself) = Pas de copier/coller
- **Cohérence** = Tous les champs ont le même style
- **Maintenance facile** = Une seule place pour modifier le style
- **Facilité d'utilisation** = Interface simplifiée

**Avant (sans CustomInput) :**

```dart
TextFormField(
  controller: emailController,
  keyboardType: TextInputType.emailAddress,
  autocorrect: false,
  decoration: InputDecoration(
    labelText: 'Email',
    border: OutlineInputBorder(),
  ),
),
// Puis on répète le même code pour le mot de passe...
```

**Après (avec CustomInput) :**

```dart
CustomInput(
  label: "Email",
  controller: loginController.emailController,
  keyboardType: TextInputType.emailAddress,
  autocorrect: false,
),
```

Beaucoup plus lisible !

---

#### 1️⃣ **Déclarer les paramètres (Lignes 3-8)**

```dart
class CustomInput extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final TextInputType keyboardType;
  final bool autocorrect;
  final bool obscureText;
```

**Que sont ces variables ?**

- **controller** = Le TextEditingController pour récupérer le texte
- **label** = Le texte à afficher au-dessus du champ ("Email", "Mot de passe", etc.)
- **keyboardType** = Type de clavier (email, number, text, etc.)
- **autocorrect** = Faut-il corriger les fautes ? (true/false)
- **obscureText** = Faut-il cacher les caractères ? (true pour mot de passe)

**Pourquoi final ?**

- Les widgets Flutter doivent être immutables
- Une fois créés, les paramètres ne peuvent pas changer

---

#### 2️⃣ **Constructeur avec valeurs par défaut (Lignes 10-16)**

```dart
const CustomInput({
  super.key,
  required this.controller,
  required this.label,
  this.keyboardType = TextInputType.text,
  this.autocorrect = true,
  this.obscureText = false,
});
```

**Explication :**

- **required** = Obligatoire à fournir (controller, label)
- **= TextInputType.text** = Valeur par défaut si pas fournie
- Si on ne spécifie pas keyboardType → sera TextInputType.text
- Si on ne spécifie pas obscureText → sera false

**Exemple d'utilisation :**

```dart
// Avec tous les paramètres
CustomInput(
  label: "Email",
  controller: emailController,
  keyboardType: TextInputType.emailAddress,
  obscureText: false,
  autocorrect: false,
)

// Ou plus court (avec les valeurs par défaut)
CustomInput(
  label: "Email",
  controller: emailController,
  keyboardType: TextInputType.emailAddress,
  autocorrect: false,
)
// obscureText sera false par défaut
```

---

#### 3️⃣ **Construire le widget (Lignes 18-30)**

```dart
@override
Widget build(BuildContext context) {
  return TextFormField(
    controller: controller,
    obscureText: obscureText,
    autocorrect: autocorrect,
    keyboardType: keyboardType,
    decoration: InputDecoration(
      labelText: label,
      border: OutlineInputBorder(),
    ),
  );
}
```

**Étape par étape :**

**TextFormField :**

- C'est le vrai composant qui affiche le champ de saisie
- CustomInput l'enveloppe avec des paramètres configurables

**Paramètres :**

- **controller** = Permet au UI de récupérer ce qu'on tape
- **obscureText** = Si true, affiche \* au lieu des lettres (mot de passe)
- **autocorrect** = La correction automatique du clavier
- **keyboardType** = Type de clavier

**decoration :**

- **labelText: label** = Affiche le label fourni
- **border: OutlineInputBorder()** = Ajoute une bordure autour du champ

**Pourquoi OutlineInputBorder() ?**

- C'est plus moderne qu'une simple ligne
- La bordure entoure complètement le champ

---

#### 🎯 **Cas d'usage dans login_screen.dart**

```dart
// Pour l'email
CustomInput(
  label: "Email",
  controller: loginController.emailController,
  keyboardType: TextInputType.emailAddress,
  autocorrect: false,
)

// Pour le mot de passe
CustomInput(
  label: "Mot de passe",
  controller: loginController.passwordController,
  obscureText: true,  // Masque les caractères
)
```

C'est la **même composante**, utilisée différemment selon les paramètres !

---

## Fichier custom_button.dart (Nouveau)

### 📄 Fichier complet

```dart
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String? text;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;

  const CustomButton({
    super.key,
    this.text,
    this.icon,
    required this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool disabled = isDisabled || isLoading;

    return ElevatedButton(
      onPressed: disabled ? null : onPressed,
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: _buildChild(),
    );
  }

  Widget _buildChild() {
    if (isLoading) {
      return const SizedBox(
        width: 18,
        height: 18,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    }

    if (icon != null && text != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [Icon(icon), const SizedBox(width: 8), Text(text!)],
      );
    }

    if (icon != null) {
      return Icon(icon);
    }

    return Text(text ?? "");
  }
}
```

### 🔍 Explication détaillée

#### 📚 **CustomButton : Un bouton flexible et réutilisable**

CustomButton peut afficher :

- Juste du texte : "Se connecter"
- Juste une icône : 🔒
- Texte + icône : 🔒 "Se connecter"
- Un indicateur de chargement : spinner

**Avantages :**

- Un seul composant pour plusieurs usages
- Gestion facile du chargement
- État désactivé automatique

---

#### 1️⃣ **Déclarer les paramètres (Lignes 3-8)**

```dart
final String? text;
final IconData? icon;
final VoidCallback? onPressed;
final bool isLoading;
final bool isDisabled;
```

**Explication du ? (nullable) :**

- **String?** = String ou null (peut ne pas avoir de valeur)
- **IconData?** = IconData ou null
- **VoidCallback?** = Fonction ou null

**Pourquoi nullable ?**

- On veut un bouton flexible
- Parfois juste du texte, parfois juste une icône

**VoidCallback ?**

- C'est une fonction qui ne retourne rien
- Exemple : `void handleLogin() { ... }`

**isLoading et isDisabled :**

- **bool** = true ou false (toujours une valeur)
- Faux par défaut

---

#### 2️⃣ **Constructeur (Lignes 10-17)**

```dart
const CustomButton({
  super.key,
  this.text,
  this.icon,
  required this.onPressed,
  this.isLoading = false,
  this.isDisabled = false,
});
```

**Explication :**

- **text, icon** = Optionnels (peuvent être null)
- **onPressed** = Obligatoire (required)
- **isLoading, isDisabled** = Faux par défaut

---

#### 3️⃣ **Gérer l'état disabled (Lignes 19-27)**

```dart
final bool disabled = isDisabled || isLoading;

return ElevatedButton(
  onPressed: disabled ? null : onPressed,
  style: ElevatedButton.styleFrom(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
  ),
  child: _buildChild(),
);
```

**Étape par étape :**

**Ligne 1 : Calculer si le bouton est désactivé**

```dart
final bool disabled = isDisabled || isLoading;
```

- Le bouton est désactivé si :
  - isDisabled est true, OU
  - isLoading est true
- **||** = OU logique

**Ligne 2 : Désactiver ou activer le bouton**

```dart
onPressed: disabled ? null : onPressed,
```

- Si disabled = true → onPressed = null (bouton gris, non cliquable)
- Si disabled = false → onPressed = la fonction fournie
- **? :** = Opérateur ternaire (if/else court)

**style :**

```dart
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
```

- Coins arrondis (BorderRadius.circular(10))
- Plus beau qu'un bouton carré

---

#### 4️⃣ **Construire le contenu du bouton (Lignes 29-50)**

```dart
Widget _buildChild() {
  if (isLoading) {
    return const SizedBox(
      width: 18,
      height: 18,
      child: CircularProgressIndicator(strokeWidth: 2),
    );
  }

  if (icon != null && text != null) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [Icon(icon), const SizedBox(width: 8), Text(text!)],
    );
  }

  if (icon != null) {
    return Icon(icon);
  }

  return Text(text ?? "");
}
```

**Explication - 4 cas différents :**

**Cas 1 : Chargement**

```dart
if (isLoading) {
  return CircularProgressIndicator(strokeWidth: 2);
}
```

- Affiche un spinner (cercle qui tourne)
- Utilisé quand on attend une réponse du serveur

**Cas 2 : Texte + Icône**

```dart
if (icon != null && text != null) {
  return Row(...);
}
```

- **Row** = Arrange horizontalement
- Icône, puis espace, puis texte
- Exemple : 🔒 "Se connecter"

**Cas 3 : Juste icône**

```dart
if (icon != null) {
  return Icon(icon);
}
```

- Affiche juste l'icône
- Exemple : Un bouton ❌ pour fermer

**Cas 4 : Juste texte**

```dart
return Text(text ?? "");
```

- Affiche le texte
- **??** = Si text est null, utilise "" (chaîne vide)
- Cas par défaut

---

#### 🎯 **Cas d'usage dans login_screen.dart**

```dart
CustomButton(text: "Se connecter", onPressed: handleLogin),
```

- **text** = "Se connecter" (affiche du texte)
- **onPressed** = handleLogin (fonction à exécuter au clic)
- **icon** = null (pas d'icône)
- **isLoading** = false (pas de spinner)
- **isDisabled** = false (bouton actif)

Cela affiche un bouton normal avec du texte.

---

## Fichier register_screen.dart (Amélioré)

### 📄 Fichier complet

```dart
import 'package:flutter/material.dart';
import 'package:my_app/controllers/register_controller.dart';
import 'package:my_app/widgets/custom_input.dart';
import 'package:my_app/screens/login_screen.dart';
import 'package:my_app/widgets/custom_button.dart';
import 'package:flutter/gestures.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final RegisterController registerController = RegisterController();

  String firstNameError = '';
  String lastNameError = '';
  String emailError = '';
  String passwordError = '';
  String confirmPasswordError = '';

  @override
  void dispose() {
    registerController.dispose();
    super.dispose();
  }

  void handleRegister() {
    final errors = registerController.register();

    setState(() {
      firstNameError = errors['firstName'] ?? '';
      lastNameError = errors['lastName'] ?? '';
      emailError = errors['email'] ?? '';
      passwordError = errors['password'] ?? '';
      confirmPasswordError = errors['confirmPassword'] ?? '';
    });

    if (errors.isEmpty) {
      ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text("Inscription réussie")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              const Text(
                'Créez votre compte',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              // Prénom
              CustomInput(
                label: "Prénom",
                controller: registerController.firstNameController,
                keyboardType: TextInputType.text,
                autocorrect: false,
              ),
              if (firstNameError.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(firstNameError,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              const SizedBox(height: 20),
              // Nom
              CustomInput(
                label: "Nom",
                controller: registerController.lastNameController,
                keyboardType: TextInputType.text,
                autocorrect: false,
              ),
              if (lastNameError.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(lastNameError,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              const SizedBox(height: 20),
              // Email
              CustomInput(
                label: "Email",
                controller: registerController.emailController,
                keyboardType: TextInputType.emailAddress,
                autocorrect: false,
              ),
              if (emailError.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(emailError,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              const SizedBox(height: 20),
              // Mot de passe
              CustomInput(
                label: "Mot de passe",
                controller: registerController.passwordController,
                obscureText: true,
              ),
              if (passwordError.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(passwordError,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              const SizedBox(height: 20),
              // Confirmer le mot de passe
              CustomInput(
                label: "Confirmer le mot de passe",
                controller: registerController.confirmPasswordController,
                obscureText: true,
              ),
              if (confirmPasswordError.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(confirmPasswordError,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              const SizedBox(height: 30),
              CustomButton(text: "Créer un compte", onPressed: handleRegister),
              const SizedBox(height: 30),
              Center(
                child: RichText(
                  text: TextSpan(
                    text: "J'ai déjà un compte 😊 ",
                    style: const TextStyle(color: Colors.black),
                    children: [
                      TextSpan(
                        text: "Je me connecte",
                        style: const TextStyle(
                          color: Color.fromARGB(255, 135, 47, 194),
                          fontWeight: FontWeight.bold,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.pop(context);
                          },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

### 🔍 Explication détaillée

**C'est exactement la même structure que LoginPage, mais avec 5 champs au lieu de 2 !**

#### 1️⃣ **Imports (Lignes 1-6)**

```dart
import 'package:flutter/material.dart';
import 'package:my_app/controllers/register_controller.dart';
import 'package:my_app/widgets/custom_input.dart';
import 'package:my_app/screens/login_screen.dart';
import 'package:my_app/widgets/custom_button.dart';
import 'package:flutter/gestures.dart';
```

**Différences avec LoginPage :**

- Import **register_controller** au lieu de login_controller
- Import **login_screen** pour pouvoir revenir à la page de connexion

---

#### 2️⃣ **Initialiser les controllers et erreurs (Lignes 16-22)**

```dart
final RegisterController registerController = RegisterController();

String firstNameError = '';
String lastNameError = '';
String emailError = '';
String passwordError = '';
String confirmPasswordError = '';
```

**5 variables d'erreur** pour les 5 champs :

- **firstNameError** = Erreur du Prénom
- **lastNameError** = Erreur du Nom
- **emailError** = Erreur de l'Email
- **passwordError** = Erreur du Mot de passe
- **confirmPasswordError** = Erreur de la Confirmation

Chaque champ peut avoir son propre message d'erreur !

---

#### 3️⃣ **Fonction dispose (Lignes 24-27)**

```dart
@override
void dispose() {
  registerController.dispose();
  super.dispose();
}
```

**Même que LoginPage** : Libère les ressources du controller

---

#### 4️⃣ **Fonction handleRegister (Lignes 29-44)**

```dart
void handleRegister() {
  final errors = registerController.register();

  setState(() {
    firstNameError = errors['firstName'] ?? '';
    lastNameError = errors['lastName'] ?? '';
    emailError = errors['email'] ?? '';
    passwordError = errors['password'] ?? '';
    confirmPasswordError = errors['confirmPassword'] ?? '';
  });

  if (errors.isEmpty) {
    ScaffoldMessenger.of(context)
      .showSnackBar(const SnackBar(content: Text("Inscription réussie")));
  }
}
```

**Même logique que handleLogin() :**

1. Appelle `registerController.register()`
2. Met à jour les 5 erreurs avec `setState()`
3. Affiche un SnackBar si pas d'erreurs

---

#### 5️⃣ **Formulaire avec 5 champs (Lignes 46-159)**

**Exemple pour le Prénom :**

```dart
// Prénom
CustomInput(
  label: "Prénom",
  controller: registerController.firstNameController,
  keyboardType: TextInputType.text,
  autocorrect: false,
),

if (firstNameError.isNotEmpty)
  Padding(
    padding: const EdgeInsets.only(top: 6),
    child: Text(
      firstNameError,
      style: const TextStyle(color: Colors.red),
    ),
  ),

const SizedBox(height: 20),
```

**Structure répétée 5 fois :**

1. **CustomInput** avec le controller correspondant
2. **Affichage de l'erreur** si elle existe
3. **SizedBox** pour l'espacement

Les 5 champs sont :

1. **Prénom** (`firstNameController`)
2. **Nom** (`lastNameController`)
3. **Email** (`emailController`, clavier email)
4. **Mot de passe** (`passwordController`, texte masqué)
5. **Confirmer mot de passe** (`confirmPasswordController`, texte masqué)

---

#### 6️⃣ **Bouton d'inscription (Ligne 160)**

```dart
CustomButton(text: "Créer un compte", onPressed: handleRegister),
```

Même que LoginPage mais avec le texte "Créer un compte"

---

#### 7️⃣ **Lien de retour à la connexion (Lignes 163-183)**

```dart
Center(
  child: RichText(
    text: TextSpan(
      text: "J'ai déjà un compte 😊 ",
      style: const TextStyle(color: Colors.black),
      children: [
        TextSpan(
          text: "Je me connecte",
          style: const TextStyle(
            color: Color.fromARGB(255, 135, 47, 194),
            fontWeight: FontWeight.bold,
          ),
          recognizer: TapGestureRecognizer()
            ..onTap = () {
              Navigator.pop(context);
            },
        ),
      ],
    ),
  ),
)
```

**Différence importante :**

- **LoginPage utilise** : `Navigator.push()` → Ajoute RegisterPage (nouvelle page par-dessus)
- **RegisterPage utilise** : `Navigator.pop()` → Retourne à LoginPage (revient en arrière)

**Pourquoi ?**

- Quand on va vers Register → PUSH (ajouter une page)
- Quand on revient à Login → POP (enlever Register, revenir au précédent)

---

### 📊 Comparaison LoginPage vs RegisterPage

| Aspect                   | LoginPage                | RegisterPage                |
| ------------------------ | ------------------------ | --------------------------- |
| **Nombre de champs**     | 2                        | 5                           |
| **StatefulWidget**       | ✅ Oui                   | ✅ Oui                      |
| **Variables d'erreur**   | 2                        | 5                           |
| **Controller**           | LoginController          | RegisterController          |
| **Bouton**               | "Se connecter"           | "Créer un compte"           |
| **Lien vers autre page** | Vers RegisterPage (push) | Vers LoginPage (pop)        |
| **Validation spéciale**  | Aucune                   | password == confirmPassword |
| **Message succès**       | "Connexion réussie"      | "Inscription réussie"       |

---

### 💡 Points clés

✅ RegisterPage suit exactement le même pattern que LoginPage
✅ Mêmes widgets réutilisables (CustomInput, CustomButton)
✅ Même logique MVC (Controller sépare logique de l'UI)
✅ Navigation bidirectionnelle entre les deux pages
✅ Affichage conditionnel des messages d'erreur
✅ Validation complète des 5 champs

---

## Concepts clés à comprendre

### 1. **Qu'est-ce qu'un Widget ?** 🎯

Un **Widget** est un élément visuel dans Flutter. C'est le bloc de construction de votre application.

**Exemples :**

- `Text` = Un texte
- `Button` = Un bouton
- `TextFormField` = Un champ de saisie
- `Column` = Un conteneur vertical
- `Scaffold` = Une structure d'écran

### 2. **StatelessWidget vs StatefulWidget** 🔄

- **StatelessWidget** = Un widget qui ne change pas (statique)
- **StatefulWidget** = Un widget qui peut changer (dynamique)

**Version 2.0 de votre app :**

- **LoginPage est maintenant StatefulWidget** pour gérer les erreurs et le changement d'état
- **CustomInput et CustomButton sont StatelessWidget** car ils n'ont pas d'état interne

### 3. **L'arborescence des Widgets (Version 2.0)** 🌳

```
MyApp (Application)
  └─ MaterialApp (Style)
      └─ LoginPage (Écran - StatefulWidget)
          └─ Scaffold (Structure)
              └─ SafeArea (Zone sûre)
                  └─ SingleChildScrollView (Défilement)
                      └─ Column (Vertical)
                          ├─ SizedBox (Espace)
                          ├─ Text (Titre "Connectez-vous pour continuer")
                          ├─ SizedBox (Espace 30)
                          ├─ CustomInput (Email) ← Widget réutilisable
                          ├─ Text (Message d'erreur email si présent)
                          ├─ SizedBox (Espace 20)
                          ├─ CustomInput (Mot de passe) ← Widget réutilisable
                          ├─ Text (Message d'erreur password si présent)
                          ├─ SizedBox (Espace 30)
                          ├─ CustomButton ("Se connecter") ← Widget réutilisable
                          ├─ SizedBox (Espace 30)
                          └─ RichText (Lien vers inscription)
```

**Changements importants (Version 2.0) :**

- ✅ CustomInput remplace TextFormField direct (réutilisable 2 fois)
- ✅ CustomButton remplace ElevatedButton direct
- ✅ Messages d'erreur affichés conditionnellement (`if (emailError.isNotEmpty)`)
- ✅ Logique séparée dans LoginController
- ✅ Navigation vers RegisterPage avec Navigator.push()

---

### 4. **Le Pattern MVC (Model-View-Controller)** 🏗️

Votre app suit maintenant le pattern **MVC** :

```
┌──────────────────────────────────────┐
│ MVC Pattern dans votre app           │
├──────────────────────────────────────┤
│ View (Interface) :                   │
│  - login_screen.dart (affichage)    │
│  - custom_input.dart (composant)    │
│  - custom_button.dart (composant)   │
│                                      │
│ Controller (Logique) :               │
│  - login_controller.dart             │
│    (validation, logique métier)     │
│                                      │
│ Model (Données) :                    │
│  - email, password (chaînes)         │
│  - errors (dictionnaire)             │
└──────────────────────────────────────┘
```

**Flux de l'application :**

1. **Vue (UI)** → L'utilisateur tape un email
2. **Controller** → Valide l'email
3. **Vue (UI)** → Affiche le message d'erreur (ou pas)

**Avantages du MVC :**

- ✅ Séparation des responsabilités
- ✅ Code plus facile à tester
- ✅ Code réutilisable
- ✅ Meilleure maintenance

---

### 5. **Le Pattern DRY (Don't Repeat Yourself)** 🔄

Votre code respecte **DRY** :

**Exemple 1 : CustomInput**

```dart
// ❌ AVANT (répétition) :
TextFormField(
  controller: emailController,
  keyboardType: TextInputType.emailAddress,
  autocorrect: false,
  decoration: InputDecoration(
    labelText: 'Email',
    border: OutlineInputBorder(),
  ),
)
// ... répétition pour le mot de passe

// ✅ APRÈS (réutilisable) :
CustomInput(
  label: "Email",
  controller: loginController.emailController,
  keyboardType: TextInputType.emailAddress,
  autocorrect: false,
)
CustomInput(
  label: "Mot de passe",
  controller: loginController.passwordController,
  obscureText: true,
)
```

**Avantages :**

- ✅ Code 50% plus court
- ✅ Une seule place pour modifier le style
- ✅ Moins de bugs
- ✅ Plus facile à maintenir

---

## Comment fonctionne l'application (Version 2.0)

### 📍 Le flux complet de l'application

#### 1️⃣ **Démarrage de l'app**

```
main()
  → runApp(MyApp())
    → MaterialApp(home: LoginPage())
      → LoginPage s'affiche à l'écran
```

#### 2️⃣ **L'utilisateur tape son email**

```
CustomInput (Email)
  → TextEditingController.text = "john@example.com"
  → Aucune validation n'est exécutée à ce stade
```

#### 3️⃣ **L'utilisateur clique sur "Se connecter"**

```
Bouton CustomButton cliqué
  → onPressed: handleLogin()
    → handleLogin() s'exécute
```

#### 4️⃣ **Validation dans LoginController**

```
handleLogin()
  → loginController.login()
    → Récupère email et password
    → Valide email (contient "@" ?)
    → Valide password (≥ 6 caractères ?)
    → Retourne errors (dictionnaire)
```

#### 5️⃣ **Mise à jour de l'interface**

```
setState(() {
  emailError = errors['email'] ?? '';
  passwordError = errors['password'] ?? '';
})
  → Flutter rafraîchit l'écran
  → Les messages d'erreur s'affichent
```

#### 6️⃣ **Deux cas**

**Cas A : Il y a des erreurs**

```
if (errors.isNotEmpty) {
  return;  // Arrête et affiche les erreurs
}
```

- Les messages d'erreur s'affichent en rouge
- L'utilisateur doit corriger

**Cas B : Pas d'erreurs**

```
if (errors.isEmpty) {
  ScaffoldMessenger.showSnackBar("Connexion réussie")
}
```

- Message "Connexion réussie" en bas
- Prêt pour la prochaine étape (connexion réelle au serveur)

---

### 🖼️ Visualisation du flux complet

```
┌─────────────────────────────────────────────────┐
│ Écran de connexion                              │
├─────────────────────────────────────────────────┤
│ Connectez-vous pour continuer                   │
│                                                 │
│ ┌──────────────────────────────────────────┐   │
│ │ Email                                    │   │
│ │ john@example.com                         │   │
│ └──────────────────────────────────────────┘   │
│                                                 │
│ ┌──────────────────────────────────────────┐   │
│ │ Mot de passe                             │   │
│ │ ••••••••                                 │   │
│ └──────────────────────────────────────────┘   │
│                                                 │
│ ┌──────────────────────────────────────────┐   │
│ │      Se connecter (Cliqué!)              │   │
│ └──────────────────────────────────────────┘   │
│                                                 │
│ ✅ Connexion réussie                            │
│    (SnackBar en bas)                            │
│                                                 │
│ Je n'ai pas de compte 🤨                        │
│ Dans ce cas je le créé (cliquable)              │
└─────────────────────────────────────────────────┘
```

---

### 🔄 Exemple avec erreur

**L'utilisateur tape un email invalide :**

```
Email : "invalid.email"  (pas de @)
Mot de passe : "123"     (moins de 6 caractères)

↓ Clique sur "Se connecter"

✗ Format email invalide
✗ Min 6 caractères
```

**Les messages d'erreur s'affichent en rouge :**

```
┌─────────────────────────────────────────────────┐
│ Connectez-vous pour continuer                   │
│                                                 │
│ ┌──────────────────────────────────────────┐   │
│ │ Email                                    │   │
│ │ invalid.email                            │   │
│ └──────────────────────────────────────────┘   │
│ ❌ Format email invalide                        │
│                                                 │
│ ┌──────────────────────────────────────────┐   │
│ │ Mot de passe                             │   │
│ │ ••••••                                   │   │
│ └──────────────────────────────────────────┘   │
│ ❌ Min 6 caractères                             │
│                                                 │
│ ┌──────────────────────────────────────────┐   │
│ │      Se connecter                        │   │
│ └──────────────────────────────────────────┘   │
└─────────────────────────────────────────────────┘
```

L'utilisateur corrige et peut réessayer.

---

### 📊 Diagramme du flux de validation

```
User Interface (login_screen.dart)
           ↓
    [Utilisateur tape]
           ↓
    TextEditingController
      (stocke le texte)
           ↓
    [Clique sur "Se connecter"]
           ↓
    handleLogin() (login_screen.dart)
           ↓
    loginController.login()
    (login_controller.dart)
           ↓
    Validation ─→ Email valide ?  ✓
                     ↓
                ✗ Format email invalide
           ↓
    Validation ─→ Password ≥ 6 ? ✓
                     ↓
                ✗ Min 6 caractères
           ↓
    Retourne errors (Map)
           ↓
    setState() rafraîchit l'UI
           ↓
    Affichage des erreurs en rouge (ou succès)
```

---

| Fichier                   | Type                    | Rôle                              | Exemple                                            |
| ------------------------- | ----------------------- | --------------------------------- | -------------------------------------------------- |
| **main.dart**             | 🎯 Point d'entrée       | Lance l'application               | `main()` → `runApp(MyApp())`                       |
| **login_screen.dart**     | 🖼️ View (Interface)     | Affiche l'écran de connexion      | Formulaire avec champs + bouton                    |
| **login_controller.dart** | 🔧 Controller (Logique) | Gère la validation et la logique  | `login()`, `validateEmail()`, `validatePassword()` |
| **custom_input.dart**     | 📦 Widget réutilisable  | Champ de saisie personnalisé      | Utilisé 2 fois : Email + Mot de passe              |
| **custom_button.dart**    | 📦 Widget réutilisable  | Bouton flexible et réutilisable   | Affiche texte, icône, ou spinner                   |
| **register_screen.dart**  | 🖼️ View (Interface)     | Page d'inscription (à développer) | Simple pour l'instant, à améliorer                 |

---

## 📊 Arborescence du projet

```
📂 lib/
├─ 📄 main.dart
├─ 📂 screens/
│  ├─ 📄 login_screen.dart (StatefulWidget - gère l'état)
│  └─ 📄 register_screen.dart (StatelessWidget - simple)
├─ 📂 controllers/
│  ├─ 📄 login_controller.dart (Logique métier)
│  └─ 📄 register_controller.dart (Logique métier)
└─ 📂 widgets/
   ├─ 📄 custom_input.dart (Widget réutilisable)
   ├─ 📄 custom_button.dart (Widget réutilisable)
   └─ 📄 custom_image.dart (optionnel)
```

---

## 🔑 Concepts clés expliqués

| Concept                   | C'est quoi ?              | Pourquoi ?                      | Exemple                        |
| ------------------------- | ------------------------- | ------------------------------- | ------------------------------ |
| **StatelessWidget**       | Un widget immutable       | Pas de données qui changent     | CustomInput, CustomButton      |
| **StatefulWidget**        | Un widget mutable         | Affiche/masque des erreurs      | LoginPage                      |
| **setState()**            | Rafraîchir l'UI           | Mettre à jour l'affichage       | Afficher les messages d'erreur |
| **TextEditingController** | Récupère le texte tapé    | Accéder à la valeur du champ    | `emailController.text`         |
| **LoginController**       | Sépare logique de UI      | Code plus organisé et testable  | Validation de l'email          |
| **Map<String, String>**   | Dictionnaire              | Stocker erreurs (clé → message) | `errors['email']`              |
| **Navigator.push()**      | Aller à une nouvelle page | Naviguer entre écrans           | Aller vers RegisterPage        |
| **SnackBar**              | Notification en bas       | Feedback utilisateur            | "Connexion réussie"            |
| **RichText**              | Texte avec styles mixtes  | Faire du texte cliquable        | Lien d'inscription coloré      |

---

## ✨ Améliorations apportées (Version 1 → Version 2)

### ❌ Version 1 (Simple)

```dart
// Tout était dans login_screen.dart
class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextFormField(...),  // Code répété
          TextFormField(...),  // Code répété
          ElevatedButton(...),  // Pas de validation
        ],
      ),
    );
  }
}
```

### ✅ Version 2 (Professional)

```dart
// Séparation des responsabilités
// 🖼️ login_screen.dart → Interface
// 🔧 login_controller.dart → Logique
// 📦 custom_input.dart → Composant réutilisable
// 📦 custom_button.dart → Composant réutilisable

// Résultat : Code plus propre, maintenable et testable
```

### Améliorations ✨

- ✅ Logique séparée de l'interface (MVC)
- ✅ Widgets réutilisables (DRY)
- ✅ Validation des données
- ✅ Gestion des erreurs
- ✅ Navigation entre pages
- ✅ Code plus professionnel

---

## 🚀 Prochaines étapes

### Niveau 2 : Améliorations simples

1. ✅ **Améliorer la validation email** : Utiliser une vraie regex

   ```dart
   bool validateEmail(String email) {
     return email.contains("@") && email.contains(".");
   }
   ```

2. ✅ **Ajouter un RegisterController** : Logique pour l'inscription

   ```dart
   class RegisterController {
     Map<String, String> register() { ... }
   }
   ```

3. ✅ **Améliorer la page RegisterPage** : Ajouter un formulaire d'inscription

4. ✅ **Ajouter des animations** : Transition fluide entre pages

### Niveau 3 : Intégration backend

5. 🚀 **Connecter à un serveur** : Appels HTTP/API

   ```dart
   // Utiliser le package http
   final response = await http.post(...);
   ```

6. 🚀 **Gérer les tokens JWT** : Authentification sécurisée

7. 🚀 **Ajouter un service d'authentification** :
   ```dart
   class AuthService {
     Future<bool> login(String email, String password) async { ... }
   }
   ```

### Niveau 4 : State Management avancé

8. 💎 **Utiliser Provider** : Gestion d'état globale

   ```dart
   ChangeNotifierProvider<AuthNotifier>(
     create: (_) => AuthNotifier(),
   )
   ```

9. 💎 **Utiliser GetX** ou **Riverpod** : Alternatives populaires

10. 💎 **Ajouter une base de données locale** : SQLite ou Hive

---

## 📚 Resources pour continuer

- [Documentation officielle Flutter](https://flutter.dev/docs)
- [Pub.dev](https://pub.dev) - Packages Flutter
- [YouTube - Traversy Media](https://www.youtube.com/c/TraversyMedia) - Tutoriels Flutter
- [Flutter Awesome](https://flutterawesome.com) - Exemples d'apps

---

**Créé le :** 13 mai 2026  
**Mis à jour le :** 13 mai 2026 (Version 2.0)
**Niveau :** Débutant → Intermédiaire  
**Status :** ✅ En développement
