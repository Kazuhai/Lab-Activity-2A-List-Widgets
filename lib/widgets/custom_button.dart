import 'package:material_ui/material_ui.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.buttonType,
    required this.buttonName,
    required this.onPressed,
  });

  final String buttonType;
  final String buttonName;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final isOutlined = buttonType.toLowerCase() == 'outlined';

    final style = isOutlined
        ? OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(
              vertical: 8,
              horizontal: 16,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            side: BorderSide(
              color: Theme.of(context).colorScheme.primary,
            ),
          )
        : ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(
              vertical: 8,
              horizontal: 16,
            ),
            backgroundColor: Theme.of(context).colorScheme.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          );

    final child = Text(
      buttonName,
      style: TextStyle(
        fontSize: 12,
        color: isOutlined
            ? Theme.of(context).colorScheme.primary
            : Colors.white,
      ),
    );

    if (isOutlined) {
      return OutlinedButton(
        onPressed: onPressed,
        style: style,
        child: child,
      );
    }

    return ElevatedButton(
      onPressed: onPressed,
      style: style,
      child: child,
    );
  }
}
