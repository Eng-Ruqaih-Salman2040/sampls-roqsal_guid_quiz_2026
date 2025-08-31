import 'package:flutter/material.dart';

class DifficultyCard extends StatelessWidget {
  final String level;
  final Color color;
  final VoidCallback onTap;
  
  const DifficultyCard({
    required this.level,
    required this.color,
    required this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 100,
          padding: EdgeInsets.all(16),
          child: Center(
            child: Text(
              level,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}