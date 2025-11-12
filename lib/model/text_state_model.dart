import 'package:celebrare_assignment/constants.dart';
import 'package:flutter/material.dart';

class TextStateModel {
  final double fontSize;
  final FontWeight fontWeight;
  final FontStyle fontStyle;
  final TextAlign textAlign;
  final TextDecoration textDecoration;
  final String fontFamily;
  final String text;

  TextStateModel({
    this.fontSize = 20.0,
    this.fontWeight = FontWeight.normal,
    this.fontStyle = FontStyle.normal,
    this.textAlign = TextAlign.left,
    this.textDecoration = TextDecoration.none,
    this.fontFamily = defaultFontFamily,
    this.text = 'Text',
  });

  bool get isBold => fontWeight == FontWeight.bold;
  bool get isItalic => fontStyle == FontStyle.italic;
  bool get isUnderLine => textDecoration == TextDecoration.underline;
  bool get isJustify => textAlign == TextAlign.justify;

  TextStateModel copyWith({
    double? fontSize,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    TextAlign? textAlign,
    TextDecoration? textDecoration,
    String? fontFamily,
    String? text,
  }) {
    return TextStateModel(
      fontSize: fontSize ?? this.fontSize,
      fontWeight: fontWeight ?? this.fontWeight,
      fontStyle: fontStyle ?? this.fontStyle,
      textAlign: textAlign ?? this.textAlign,
      textDecoration: textDecoration ?? this.textDecoration,
      fontFamily: fontFamily ?? this.fontFamily,
      text: text ?? this.text,
    );
  }
}
