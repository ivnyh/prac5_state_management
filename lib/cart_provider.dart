import 'package:flutter/material.dart';
import 'package:prac5_state_management_monday/item.dart';

class CartProvider extends ChangeNotifier {
  final List<Item> itemList = [];

  void add(Item item){
    itemList.add(item);
    notifyListeners();
  }

  void remove(Item item){
    itemList.remove(item);
    notifyListeners();
  }
}