import 'package:flutter/material.dart';

class LogoBox extends StatelessWidget {
  final String assetPath;
  final double size;
  final double padding;
  final double radius;

  const LogoBox({
    super.key,
    required this.assetPath,
    this.size = 70,
    this.padding = 15,
    this.radius = 18,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Image.asset(assetPath, fit: BoxFit.contain),
    );
  }
}
