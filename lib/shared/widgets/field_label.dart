import 'package:flutter/material.dart';

class FieldLabel extends StatelessWidget {
  final String text;
  final bool isRequired;
  final String? helperText;
  final TextStyle? style;
  final Color? color;
  final EdgeInsetsGeometry padding;

  const FieldLabel(
      this.text, {
        super.key,
        this.isRequired = false,
        this.helperText,
        this.style,
        this.color,
        this.padding = const EdgeInsets.only(bottom: 8.0),
      });

  @override
  Widget build(BuildContext context) {
    final textColor = color ?? Colors.grey.shade800;

    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  text,
                  style: style ??
                      TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                ),
              ),
              if (isRequired)
                Text(
                  '*',
                  style: TextStyle(
                    color: Colors.red.shade400,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
          if (helperText != null)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                helperText!,
                style: TextStyle(
                  fontSize: 12.5,
                  color: Colors.grey.shade600,
                ),
              ),
            ),
        ],
      ),
    );
  }
}