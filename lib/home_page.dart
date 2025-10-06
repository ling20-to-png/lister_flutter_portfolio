import 'package:flutter/material.dart';
import 'widgets/profile_card.dart';
import 'widgets/project_card.dart';
import 'widgets/skills_section.dart';
import 'widgets/section_header.dart';

class HomePage extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const HomePage({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Map<String, String>> projects = [
    {
      'title': 'Online Scholarship Management',
      'description': 'Helping students to apply scholarship.',
    },
    {'title': 'Personal Porfolio', 'description': 'Personal Porfolio.'},
  ];

  final List<Map<String, dynamic>> hardSkills = [
    {'name': 'fixing', 'icon': Icons.pan_tool_sharp},
    {'name': 'electronics', 'icon': Icons.computer_outlined},
  ];

  final List<Map<String, dynamic>> softSkills = [
    {'name': 'cramming', 'icon': Icons.lightbulb_outline},
    {'name': 'writing', 'icon': Icons.note_sharp},
    {'name': 'Time Management', 'icon': Icons.schedule},
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = widget.themeMode == ThemeMode.dark;

    final List<Widget> pages = [
      const ProfileCard(),
      ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SectionHeader(title: 'Projects'),
          const SizedBox(height: 8),
          ...projects.map((p) => ProjectCard(project: p)),
        ],
      ),
      ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SectionHeader(title: 'Hard Skills'),
          const SizedBox(height: 8),
          SkillsSection(skills: hardSkills),
          const SizedBox(height: 16),
          const SectionHeader(title: 'Soft Skills'),
          const SizedBox(height: 8),
          SkillsSection(skills: softSkills),
        ],
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Portfolio'),
        actions: [
          IconButton(
            tooltip: isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
            icon: Icon(isDark ? Icons.wb_sunny : Icons.nightlight_round),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.black,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          BottomNavigationBarItem(
            icon: Icon(Icons.file_copy),
            label: "Projects",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart_outlined),
            label: "Skills",
          ),
        ],
      ),
    );
  }
}
