import 'package:flutter/material.dart';
import 'package:teccod_test/core/widgets/loader.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.title,
    required this.onPressed,
    required this.loading,
    this.color,
    this.textColor,
  });

  final String? title;
  final VoidCallback? onPressed;
  final bool loading;
  final Color? color;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    final style = ButtonStyle(
      elevation: const WidgetStatePropertyAll(0),
      padding: WidgetStateProperty.all<EdgeInsetsGeometry>(const .all(0)),
      shape: WidgetStateProperty.all<OutlinedBorder?>(
        RoundedRectangleBorder(borderRadius: .circular(8)),
      ),
      backgroundColor: WidgetStateProperty.all(color ?? Colors.blue),
    );

    return ElevatedButton(
      onPressed: () {
        if (loading) return;
        onPressed?.call();
      },
      style: style,
      child: Row(
        mainAxisAlignment: .center,
        children: [
          loading
              ? const AppLoader()
              : Text(
                  title ?? '',
                  textAlign: .center,
                  style: TextStyle(color: textColor),
                ),
        ],
      ),
    );
  }
}
