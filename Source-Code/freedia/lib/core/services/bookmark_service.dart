import 'package:material_ui/material_ui.dart';

enum SavedItemType {
  right('Right'),
  article('Article'),
  info('Info');

  const SavedItemType(this.label);
  final String label;
}

class SavedItem {
  const SavedItem({
    required this.id,
    required this.type,
    required this.title,
    required this.badge,
    required this.summary,
    required this.route,
    required this.icon,
  });

  final String id;
  final SavedItemType type;
  final String title;
  final String badge;
  final String summary;
  final String route;
  final IconData icon;
}

class BookmarkService extends ChangeNotifier {
  BookmarkService._();

  static final BookmarkService instance = BookmarkService._();

  final List<SavedItem> _items = [];

  List<SavedItem> get items => List.unmodifiable(_items);

  int get count => _items.length;

  bool isSaved(String id) => _items.any((item) => item.id == id);

  /// Toggles the item and returns true if it is now saved.
  bool toggle(SavedItem item) {
    final existingIndex = _items.indexWhere((e) => e.id == item.id);
    if (existingIndex >= 0) {
      _items.removeAt(existingIndex);
      notifyListeners();
      return false;
    } else {
      _items.insert(0, item);
      notifyListeners();
      return true;
    }
  }

  void remove(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  void clearAll() {
    if (_items.isEmpty) return;
    _items.clear();
    notifyListeners();
  }
}
