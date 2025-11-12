import 'package:flutter/material.dart';

class UndoRedoButton extends StatelessWidget {
  final IconData icon;
  final String name;
  final VoidCallback? onPressed;

  const UndoRedoButton({
    super.key,
    required this.name,
    required this.onPressed,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(foregroundColor: Colors.black87),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 10),
          Icon(icon, size: 30),
          SizedBox(height: 2),
          Text(name, style: TextStyle(fontSize: 15)),
        ],
      ),
    );
  }
}
