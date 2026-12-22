import 'package:material_ui/material_ui.dart';

class ButtonCustom extends StatelessWidget {
  final String text;
  final String? subText;
  final VoidCallback onTap;

  const ButtonCustom({
    super.key,
    required this.text,
    this.subText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.green,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [Text(text), if (subText != null) Text(subText!)],
        ),
      ),
    );
  }
}
