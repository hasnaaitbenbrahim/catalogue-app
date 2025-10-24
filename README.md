# Catalogue App - Flutter Navigation

Une application Flutter de catalogue de produits avec navigation multi-écrans.

## Fonctionnalités

- **Page d'accueil** : Affiche une liste de produits avec leurs prix
- **Page de détails** : Affiche les informations complètes d'un produit sélectionné
- **Navigation** : Utilise Navigator.push() et Navigator.pop() pour la navigation entre écrans
- **Passage de données** : Les informations du produit sont passées entre les pages

## Structure du projet

```
catalogue_app/
├── main.dart           # Point d'entrée de l'application
├── home_page.dart      # Page d'accueil avec la liste des produits
├── details_page.dart   # Page de détails d'un produit
├── pubspec.yaml        # Configuration des dépendances
└── README.md           # Ce fichier
```

## Comment exécuter

1. Assurez-vous d'avoir Flutter installé sur votre système
2. Naviguez vers le dossier du projet :
   ```bash
   cd catalogue_app
   ```
3. Installez les dépendances :
   ```bash
   flutter pub get
   ```
4. Lancez l'application :
   ```bash
   flutter run
   ```

## Produits disponibles

- **Ordinateur** - 3500.0 MAD
- **Smartphone** - 1200.0 MAD  
- **Casque audio** - 250.0 MAD
- **Montre connectée** - 450.0 MAD

## Navigation

- Appuyez sur un produit dans la liste pour voir ses détails
- Utilisez le bouton "Retour" pour revenir à la liste des produits
