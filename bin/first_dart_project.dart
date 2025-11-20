import 'dart:io';

import 'package:first_dart_project/product.dart';

void main(List<String> arguments) {
  Product p1 = Product<int>(
    productName: "Ordinateur",
    productQty: 5,
    productPrice: 500,
  );

  Product p2 = Product<double>(
    productName: "Souris",
    productQty: 5,
    productPrice: 50.4,
  );

  List<Product> productList = [p1, p2];
  productList.sort();

  print(productList);

  print("MENU\n");
  print("1. Ajouter produit\n");
  print("2. Afficher produit\n");

  String? input = stdin.readLineSync();
  int? menu = int.tryParse(input ?? "");

  print(menu);
}
