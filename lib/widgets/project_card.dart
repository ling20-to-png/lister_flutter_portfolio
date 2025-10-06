import 'package:flutter/material.dart';

class ProjectCard extends StatelessWidget {
  final Map<String, String> project;

  const ProjectCard({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const Icon(Icons.folder, size: 32, color: Colors.red),
        title: Text(project['title'] ?? 'Untitled Project'),
        subtitle: Text(project['description'] ?? ''),
        trailing: IconButton(
          icon: const Icon(Icons.open_in_new, color: Colors.black),
          onPressed: () {},
        ),
      ),
    );
  }
}
