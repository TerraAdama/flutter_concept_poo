import 'package:flutter/material.dart';
import 'dart:math' as math;

class Personne {
  String nom;
  int age;

  // Constructeur
  Personne(this.nom, this.age);

  // Méthode
  void sePresenter() {
    print("Bonjour, je m'appelle $nom et j'ai $age ans.");
  }
}

class Salarie extends Personne {
  double salaire; // Attribut spécifique

  // Constructeur faisant appel à la classe parente (super)
  Salarie(String nom, int age, this.salaire) : super(nom, age);

  // Redéfinition (Polymorphisme)
  @override
  void sePresenter() {
    print(
        "Bonjour, Je suis un Salarié, je m'appelle $nom, j'ai $age ans et mon salaire est de $salaire €.");
  }

  // Méthode spécifique
  void augmentation(double montant) {
    salaire += montant;
    print("Nouveau salaire pour $nom : $salaire €.");
  }
}

class Point {
  //final num x, y; // final -> constant
  num x, y;

  // Un constructeur avec deux paramètres obligatoires
  Point(this.x, this.y);

  // Un constructeur nommé avec une liste d'initialisation
  Point.origin()
      : x = 0,
        y = 0;

  affiche() {
    print("[${x},${y}]");
  }

  num distance(Point p) {
    var dx = x - p.x;
    var dy = y - p.y;
    return math.sqrt(dx * dx + dy * dy);
  }

  Point operator +(Point p) => Point(x + p.x, y + p.y);
}

class Rectangle {
  int longueur;
  int largeur;

  Rectangle(this.longueur, this.largeur);
  // méthode qui calcul la surface du rectangle
  int surface() {
    return this.longueur * this.largeur;
  }

  // méthode qui calcul le périmètre du rectangle
  int perimetre() {
    return 2 * (this.longueur + this.largeur);
  }
}

void main() {
  // Création d'un objet Personne
  Personne p1 = Personne("Alice", 30);
  p1.sePresenter();

  // Création d'un objet Salarie
  Salarie s1 = Salarie("Bob", 35, 5000);
  s1.sePresenter();
  s1.augmentation(300);

  var pt1 = Point(2, 5);
  print(pt1.x);
  print(pt1.y);
  pt1.affiche();
  var pt2 = Point.origin();
  pt2.affiche();
  var distance = pt1.distance(pt2);
  print(distance);

  var R = new Rectangle(10, 5);
  print("La surface du rectangle R est : ${R.surface()}  ");
  // Affiche: La surface du rectangle R est : 50
  print("Le périmètre du rectangle R est : ${R.perimetre()}  ");
  // Affiche: Le périmètre du rectangle R est : 30
}
