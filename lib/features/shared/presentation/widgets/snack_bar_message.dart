import 'package:material_ui/material_ui.dart';

/// Shows [message], replacing any message still on screen.
void showSnackBarMessage(
  BuildContext context,
  String message, {
  SnackBarAction? action,
}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(content: Text(message), action: action, persist: false),
    );
}
