import 'package:flutter/material.dart';

void main() {
  runApp(const CourseDashboardApp());
}

class CourseDashboardApp extends StatelessWidget {
  const CourseDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Course Dashboard',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  double _buttonScale = 1.0;
  String _selectedCategory = "Science";

  // Course data
  final List<Map<String, dynamic>> courses = [
    {"name": "Mathematics", "instructor": "Dr. Smith", "icon": Icons.calculate},
    {"name": "Physics", "instructor": "Dr. Brown", "icon": Icons.science},
    {"name": "History", "instructor": "Prof. Adams", "icon": Icons.book},
    {"name": "Computer Science", "instructor": "Dr. Green", "icon": Icons.computer},
    {"name": "Art", "instructor": "Mr. White", "icon": Icons.palette},
  ];

  final List<String> categories = ["Science", "Arts", "Technology"];

  // Pages for bottom nav
  List<Widget> get _pages => [
        _homePage(),
        _coursesPage(),
        _profilePage(),
      ];

  // Home Page
  Widget _homePage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("Welcome to the Course Dashboard",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),

          // Dropdown for course categories
          DropdownButton<String>(
            value: _selectedCategory,
            items: categories
                .map((cat) => DropdownMenuItem(
                      value: cat,
                      child: Text(cat),
                    ))
                .toList(),
            onChanged: (value) {
              setState(() {
                _selectedCategory = value!;
              });
            },
          ),
          const SizedBox(height: 10),
          Text("Selected Category: $_selectedCategory"),

          const SizedBox(height: 30),

          // Animated Button
          GestureDetector(
            onTapDown: (_) {
              setState(() {
                _buttonScale = 1.2;
              });
            },
            onTapUp: (_) {
              setState(() {
                _buttonScale = 1.0;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("You enrolled in a course!")),
              );
            },
            child: AnimatedScale(
              scale: _buttonScale,
              duration: const Duration(milliseconds: 200),
              child: ElevatedButton(
                onPressed: () {},
                child: const Text("Enroll in a Course"),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Courses Page
  Widget _coursesPage() {
    return ListView.builder(
      itemCount: courses.length,
      itemBuilder: (context, index) {
        final course = courses[index];
        return ListTile(
          leading: Icon(course['icon']),
          title: Text(course['name']),
          subtitle: Text("Instructor: ${course['instructor']}"),
        );
      },
    );
  }

  // Profile Page
  Widget _profilePage() {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          _showExitDialog();
        },
        child: const Text("Logout"),
      ),
    );
  }

  // Exit Confirmation Dialog
  void _showExitDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Exit Confirmation"),
        content: const Text("Are you sure you want to exit the app?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("No"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context); // Close the app screen
            },
            child: const Text("Yes"),
          ),
        ],
      ),
    );
  }

  // Build main widget
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(["Home", "Courses", "Profile"][_selectedIndex]),
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Courses"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
