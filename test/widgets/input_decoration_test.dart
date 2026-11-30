import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prism_ui/prism_ui.dart';

void main() {
  const filled = InputDecorationThemeData(
    focusedBorder: AppInputBorder(borderSide: BorderSide(width: 2)),
    focusedErrorBorder: AppInputBorder(borderSide: BorderSide(width: 2)),
    enabledBorder: AppInputBorder(),
    errorBorder: AppInputBorder(),
    disabledBorder: AppInputBorder(),
  );

  test('a collapsed field keeps its own border in every state', () {
    final decoration = const InputDecoration.collapsed(
      hintText: '',
    ).applyDefaults(filled);

    for (final border in [
      decoration.enabledBorder,
      decoration.disabledBorder,
      decoration.focusedBorder,
      decoration.errorBorder,
      decoration.focusedErrorBorder,
    ]) {
      expect(border, isA<NoInputBorder>());
    }
  });

  test('a full field still takes the theme state borders', () {
    final decoration = const InputDecoration().applyDefaults(filled);

    expect(decoration.focusedBorder, filled.focusedBorder);
    expect(decoration.enabledBorder, filled.enabledBorder);
  });
}
