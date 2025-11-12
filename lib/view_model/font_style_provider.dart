import 'package:celebrare_assignment/model/text_state_model.dart';
import 'package:celebrare_assignment/view_model/history_provider.dart';
import 'package:flutter/material.dart';

class FontStyleProvider with ChangeNotifier {
  final HistoryProvider _historyProvider;

  TextStateModel _textStateModel;

  FontStyleProvider(this._historyProvider)
    : _textStateModel = TextStateModel() {
    _historyProvider.addChangedState(_textStateModel, notify: false);
  }

  String get text => _textStateModel.text;
  double get fontSize => _textStateModel.fontSize;
  String get family => _textStateModel.fontFamily;

  FontWeight get fontWeight => _textStateModel.fontWeight;
  FontStyle get fontStyle => _textStateModel.fontStyle;
  TextAlign get textAlign => _textStateModel.textAlign;
  TextDecoration get underLine => _textStateModel.textDecoration;

  bool get isBold => _textStateModel.isBold;
  bool get isItalic => _textStateModel.isItalic;
  bool get isUnderLine => _textStateModel.isUnderLine;
  bool get isJustify => _textStateModel.isJustify;

  void updateText(String editedText) {
    _textStateModel = _textStateModel.copyWith(text: editedText);
    _updateStateAndNotify();
  }

  void changeFontSize(bool isIncrease) {
    double newSize = isIncrease
        ? _textStateModel.fontSize + 1
        : _textStateModel.fontSize - 1;
    if (newSize < 1) newSize = 1;

    _textStateModel = _textStateModel.copyWith(fontSize: newSize);
    _updateStateAndNotify();
  }

  void toggleBold() {
    _textStateModel = _textStateModel.copyWith(
      fontWeight: _textStateModel.isBold ? FontWeight.normal : FontWeight.bold,
    );
    _updateStateAndNotify();
  }

  void toggleItalic() {
    _textStateModel = _textStateModel.copyWith(
      fontStyle: _textStateModel.isItalic ? FontStyle.normal : FontStyle.italic,
    );
    _updateStateAndNotify();
  }

  void toggleUnderLine() {
    _textStateModel = _textStateModel.copyWith(
      textDecoration: _textStateModel.isUnderLine
          ? TextDecoration.none
          : TextDecoration.underline,
    );
    _updateStateAndNotify();
  }

  void toggleTextAlign() {
    _textStateModel = _textStateModel.copyWith(
      textAlign: _textStateModel.textAlign == TextAlign.justify
          ? TextAlign.center
          : TextAlign.justify,
    );
    _updateStateAndNotify();
  }

  void changeFontFamily(String newFont) {
    _textStateModel = _textStateModel.copyWith(fontFamily: newFont);
    _updateStateAndNotify();
  }

  void _updateStateAndNotify() {
    _historyProvider.addChangedState(_textStateModel);

    notifyListeners();
  }

  void restoreStateFromHistory(TextStateModel state) {
    _textStateModel = state;
    notifyListeners();
  }
}
