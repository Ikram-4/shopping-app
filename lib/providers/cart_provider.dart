import 'package:flutter/material.dart';
import 'package:learn_pr/consts.dart';

class CartProvider extends ChangeNotifier {
  final List<Product> _items = [];
  //getter
  List<Product> get items => _items;
  //make a function to add items to cart
  void add(Product product) {
    _items.add(product);
    notifyListeners();
  }
  //make a function to remove items from cart
  void remove(Product product) {
    _items.remove(product);
    notifyListeners();
  }
  //make a function to clear the cart
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
  //make a function to get total price
  double getCartTotal() {
    return _items.fold(0, (previousValue, item) => previousValue + item.price);
  }
  }