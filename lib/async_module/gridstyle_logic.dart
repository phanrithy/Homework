import 'package:flutter/material.dart';

class GridStyleLogic extends ChangeNotifier {
  bool _isGridStyle =true;

  

  bool get isGridStyle => _isGridStyle;

  void toggleStyle() {
    _isGridStyle = !_isGridStyle;
    notifyListeners();
  }

 
}