import 'package:material_ui/material_ui.dart';

class MyOperationButton extends StatelessWidget {
  const MyOperationButton({
    super.key,
    required this.symbol,
    required this.onPressed,
  });

  final String symbol;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      child: Text(
        symbol,
        style: const TextStyle(fontSize: 20),
      ),
    );
  }
}
