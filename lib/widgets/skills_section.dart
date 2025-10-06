import 'package:flutter/material.dart';

class SkillsSection extends StatelessWidget {
  final List<Map<String, dynamic>> skills;

  const SkillsSection({super.key, required this.skills});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: skills.map((s) {
        return Chip(
          avatar: Icon(
            s['icon'],
            size: 18,
            color: Colors.red, 
          ),
          label: Text(
            s['name'],
            style: const TextStyle(color: Colors.grey), 
          ),
          backgroundColor: Colors.black12,
        );
      }).toList(),
    );
  }
}
