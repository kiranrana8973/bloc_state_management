import 'package:material_ui/material_ui.dart';

class MyLoadingButton extends StatelessWidget {
  const MyLoadingButton({
    super.key,
    required this.text,
    required this.icon,
    required this.isLoading,
    required this.onPressed,
  });

  final String text;
  final IconData icon;
  final bool isLoading;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: isLoading ? null : onPressed,
      icon: isLoading
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Icon(icon),
      label: Text(isLoading ? 'Saving...' : text),
    );
  }
}
