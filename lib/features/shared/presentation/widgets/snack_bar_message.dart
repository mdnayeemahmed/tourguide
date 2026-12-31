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
      SnackBar(
        content: Text(message),
        action: action,
        // Long enough to read the message and reach the button.
        duration: const Duration(seconds: 6),
        persist: false,
      ),
    );
}
