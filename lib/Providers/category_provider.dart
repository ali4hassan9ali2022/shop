import 'package:flutter/material.dart';
import 'package:shop/Models/category_model.dart';

class CategoryProvider extends ChangeNotifier {
  final Map<CategoryModel, int> carts = {};

  void addCategory(CategoryModel category) {
    if (carts.containsKey(category)) {
      carts[category] = carts[category]! + 1;
    } else {
      carts[category] = 1;
    }
    notifyListeners();
  }

  void addQuantity(CategoryModel category) {
    carts[category] = carts[category]! + 1;
    notifyListeners();
  }

  void removeQuantity(CategoryModel category) {
    if (carts[category]! > 1) {
      carts[category] = carts[category]! - 1;
    } else {
      carts.remove(category);
    }
    notifyListeners();
  }

  int getQuantity(CategoryModel category) {
    return carts[category] ?? 0;
  }

  void removeCategory(CategoryModel category) {
    carts.remove(category);
    notifyListeners();
  }

  double getTotalPrice() {
    double totalPrice = 0;
    carts.forEach((cstegory, quantity) {
      totalPrice += cstegory.price * quantity;
    });
    return totalPrice;
  }
}
