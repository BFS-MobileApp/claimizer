import 'package:flutter/material.dart';

import '../../base/provider/base_provider.dart';

class MainProvider<T> extends BaseProvider<T> {
  bool _isUserLoggedIn = false;

  bool get isUserLoggedIn => _isUserLoggedIn;

  set isUserLoggedIn(bool value) {
    _isUserLoggedIn = value;
    notifyListeners();
  }

  DateTime? _lastPressedAt;

  DateTime get lastPressedAt => _lastPressedAt!;

  set lastPressedAt(DateTime value) {
    _lastPressedAt = value;
    notifyListeners();
  }

  TabController? _tabController;

  TabController get tabController => _tabController!;

  /// Used from initState: stores the controller without notifying listeners
  /// (notifying while the tree is building throws "setState() called during
  /// build").
  void attachTabController(TabController value) => _tabController = value;

  set tabController(TabController value) {
    _tabController = value;
    notifyListeners();
  }



  PageController _pageController = PageController();

  PageController get pageController => _pageController;

  set pageController(PageController value) {
    _pageController = value;
    notifyListeners();
  }
}
