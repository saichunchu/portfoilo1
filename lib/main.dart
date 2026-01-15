import 'package:flutter/material.dart';

void main() {
  runApp(const NetflixPortfolioApp());
}

class NetflixPortfolioApp extends StatelessWidget {
  const NetflixPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sai | Portfolio',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        fontFamily: 'Roboto',
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE50914),
        ),
      ),
      home: const PortfolioHome(),
    );
  }
}

class PortfolioHome extends StatefulWidget {
  const PortfolioHome({super.key});

  @override
  State<PortfolioHome> createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome> {
  final ScrollController _controller = ScrollController();

  final projects = [
    {
      'title': 'KredEye Attendance App',
      'desc': 'Face Recognition & Biometric Sync System',
    },
    {
      'title': 'Multiplayer Tic Tac Toe',
      'desc': 'Realtime Game using Firebase',
    },
    {
      'title': 'Expense Tracker',
      'desc': 'Analytics-driven Flutter App',
    },
    {
      'title': 'News App',
      'desc': 'REST API + Clean UI',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        controller: _controller,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildNavbar(),
            _buildHero(),
            _buildSectionTitle('FEATURED PROJECTS'),
            _buildProjectRow(),
            _buildSectionTitle('SKILLS'),
            _buildSkills(),
            _buildContact(),
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  // ================= NAVBAR =================
  Widget _buildNavbar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          Text(
            'SAI',
            style: TextStyle(
              color: Color(0xFFE50914),
              fontSize: 30,
              fontWeight: FontWeight.w900,
              letterSpacing: 3,
            ),
          ),
          Text(
            'FLUTTER ENGINEER',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
              letterSpacing: 2,
            ),
          )
        ],
      ),
    );
  }

  // ================= HERO =================
  Widget _buildHero() {
    return Container(
      height: 600,
      padding: const EdgeInsets.symmetric(horizontal: 80),
      alignment: Alignment.centerLeft,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'SAI CHUNCHU',
            style: TextStyle(
              fontSize: 80,
              fontWeight: FontWeight.w900,
              letterSpacing: -2,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            height: 4,
            width: 120,
            color: const Color(0xFFE50914),
          ),
          const SizedBox(height: 30),
          const Text(
            'FLUTTER DEVELOPER • UI ENGINEER',
            style: TextStyle(
              fontSize: 22,
              color: Colors.white70,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 40),
          Row(
            children: [
              _netflixButton('VIEW PROJECTS', true),
              const SizedBox(width: 16),
              _netflixButton('CONTACT ME', false),
            ],
          ),
        ],
      ),
    );
  }

  Widget _netflixButton(String text, bool filled) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      decoration: BoxDecoration(
        color: filled ? const Color(0xFFE50914) : Colors.white24,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  // ================= SECTION TITLE =================
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(60, 60, 0, 20),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          letterSpacing: 2,
        ),
      ),
    );
  }

  // ================= PROJECT ROW =================
  Widget _buildProjectRow() {
    return SizedBox(
      height: 260,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 60),
        scrollDirection: Axis.horizontal,
        itemCount: projects.length,
        itemBuilder: (context, index) {
          return _projectCard(projects[index]);
        },
      ),
    );
  }

  Widget _projectCard(Map project) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 240,
        margin: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.circular(6),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                project['title'],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                project['desc'],
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= SKILLS =================
  Widget _buildSkills() {
    final skills = {
      'Flutter': 0.95,
      'Dart': 0.92,
      'Firebase': 0.88,
      'REST APIs': 0.90,
      'UI/UX': 0.87,
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 60),
      child: Column(
        children: skills.entries.map((e) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(e.key),
                const SizedBox(height: 8),
                Container(
                  height: 4,
                  color: Colors.white12,
                  child: FractionallySizedBox(
                    widthFactor: e.value,
                    alignment: Alignment.centerLeft,
                    child: Container(
                      color: const Color(0xFFE50914),
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  // ================= CONTACT =================
  Widget _buildContact() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 120),
      alignment: Alignment.center,
      child: Column(
        children: const [
          Text(
            'READY TO BUILD SOMETHING AMAZING?',
            style: TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.w900,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 30),
          Text(
            'Let’s work together on your next product.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  // ================= FOOTER =================
  Widget _buildFooter() {
    return Padding(
      padding: const EdgeInsets.all(30),
      child: Center(
        child: Text(
          '© 2025 Sai Chunchu',
          style: TextStyle(color: Colors.white38),
        ),
      ),
    );
  }
}
