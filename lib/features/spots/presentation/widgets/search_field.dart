import 'dart:ui';

import 'package:material_ui/material_ui.dart';

/// A frosted search bar made to sit on a photo or a dark app bar.
class SearchField extends StatelessWidget {
  const SearchField({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  static final BorderRadius _radius = BorderRadius.circular(32);

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: _radius,
    borderSide: BorderSide(color: color),
  );

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: _radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: TextField(
          controller: controller,
          onChanged: onChanged,
          onTapOutside: (_) => FocusScope.of(context).unfocus(),
          textInputAction: TextInputAction.search,
          autocorrect: false,
          cursorColor: Colors.white,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: 'Where do you want to go?',
            hintMaxLines: 1,
            hintStyle: const TextStyle(color: Colors.white),
            filled: true,
            fillColor: Colors.black26,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 14,
            ),
            enabledBorder: _border(Colors.white38),
            focusedBorder: _border(Colors.white),
            suffixIcon: ValueListenableBuilder(
              valueListenable: controller,
              builder: (_, value, _) => value.text.isEmpty
                  ? const Icon(Icons.search, color: Colors.white)
                  : IconButton(
                      onPressed: onClear,
                      tooltip: 'Clear search',
                      color: Colors.white,
                      icon: const Icon(Icons.close),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
