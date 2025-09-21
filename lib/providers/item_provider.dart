import 'package:flutter/foundation.dart';
import '../models/item.dart';

class ItemProvider extends ChangeNotifier {
  final List<Item> _items = [
    Item(id: '1', name: 'เสื้อเชิ้ต', description: 'สีขาว ขนาด M', price: 299.0),
    Item(id: '2', name: 'กางเกงยีนส์', description: 'สีน้ำเงิน', price: 799.0),
  ];

  List<Item> get items => [..._items];

  Item findById(String id) {
    return _items.firstWhere((item) => item.id == id);
  }

  void updateItem(String id, Item newItem) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index >= 0) {
      _items[index] = newItem;
      notifyListeners();
    }
  }

  void addItem(Item item) {
    _items.add(item);
    notifyListeners();
  }

  void removeItem(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }
}
