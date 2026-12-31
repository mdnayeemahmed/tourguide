import 'package:material_ui/material_ui.dart';

extension UtilsExtension on BuildContext {
  TextTheme get textTheme => TextTheme.of(this);

  ColorScheme get colors => ColorScheme.of(this);
}
