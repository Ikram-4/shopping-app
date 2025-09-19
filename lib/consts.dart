import 'package:flutter/material.dart';

class Product {
  final int id;
  final String name;
  final double price;
  final Color color;
  Product({required this.id, required this.name, required this.price, required this.color});
}


final List<Product> products = [
  Product(id: 1, name: 'Apple', price: 29.99, color: Colors.red),
  Product(id: 2, name: 'guava', price: 19.99, color: Colors.green),
  Product(id: 3, name: 'fish', price: 39.99, color: Colors.blue),
  Product(id: 4, name: 'orange', price: 49.99, color: Colors.orange),
  Product(id: 5, name: 'brinjal', price: 59.99, color: Colors.purple),
  Product(id: 6, name: 'Lemon', price: 24.99, color: Colors.yellow),

  Product(id: 7, name: 'water', price: 34.99, color: Colors.cyan),
  Product(id: 8, name: 'nothing lmao', price: 44.99, color: Colors.pink),
  Product(id: 9, name: 'oneplus', price: 54.99, color: Colors.teal),
  Product(id: 10, name: 'Mi', price: 64.99, color: Colors.lime),
];