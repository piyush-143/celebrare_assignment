import 'package:celebrare_assignment/model/text_state_model.dart';
import 'package:celebrare_assignment/view_model/font_style_provider.dart';
import 'package:flutter/material.dart';

class HistoryProvider with ChangeNotifier {
  List<TextStateModel> _textHistory = [];
  int _currentIndex = -1;

  FontStyleProvider? _fontStyleProvider;

  void setFontStyleProvider(FontStyleProvider provider) {
    _fontStyleProvider = provider;
  }

  bool get canUndo => _currentIndex > 0;
  bool get canRedo => _currentIndex < _textHistory.length - 1;

  void addChangedState(TextStateModel newState, {bool notify = true}) {
    if (_currentIndex < _textHistory.length - 1) {
      _textHistory = _textHistory.sublist(0, _currentIndex + 1);
    }
    _textHistory.add(newState);
    _currentIndex++;

    if (notify) {
      notifyListeners();
    }
  }

  void undo() {
    if (!canUndo || _fontStyleProvider == null) return;
    _currentIndex--;
    final stateToApply = _textHistory[_currentIndex];

    _fontStyleProvider!.restoreStateFromHistory(stateToApply);
    notifyListeners();
  }

  void redo() {
    if (!canRedo || _fontStyleProvider == null) return;
    _currentIndex++;
    final stateToApply = _textHistory[_currentIndex];

    _fontStyleProvider!.restoreStateFromHistory(stateToApply);
    notifyListeners();
  }
}
