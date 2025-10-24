import 'package:demo101/screens/reports.dart';
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import '../screens/dashboard.dart';
import '../screens/assignments.dart';



class SharedLayout extends StatefulWidget {
  final Widget child;
  final int currentIndex;

  const SharedLayout({
    super.key,
    required this.child,
    required this.currentIndex,
  });

  @override
  State<SharedLayout> createState() => _SharedLayoutState();
}

class _SharedLayoutState extends State<SharedLayout> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.currentIndex;
  }

  @override
  void didUpdateWidget(SharedLayout oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex) {
      _selectedIndex = widget.currentIndex;
    }
  }

  void _onNavigationTap(int index) {
    if (index == _selectedIndex) return; // Don't navigate if already on the same page

    setState(() {
      _selectedIndex = index;
    });

    // Handle navigation with animated page transitions
    switch (index) {
      case 0:
        // Navigate to Dashboard
        Navigator.pushAndRemoveUntil(
          context,
          _createRoute(const Dashboard()),
          (route) => false,
        );
        break;
      case 1:
        // Navigate to Assignments
        Navigator.pushAndRemoveUntil(
          context,
          _createRoute(const Assignments()),
          (route) => false,
        );
        break;
      case 2:
       Navigator.pushAndRemoveUntil(
          context,
          _createRoute(const Reports()),
          (route) => false,
        );
        break;
      
        // Navigate to Reports
        
        
      case 3:
        // Navigate to Profile (placeholder)
        break;
    }
  }

  Route _createRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 0.05);
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        var offsetAnimation = animation.drive(tween);

        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: offsetAnimation,
            child: child,
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: const Color.fromARGB(255, 9, 27, 51), // Dark background
        buttonBackgroundColor: const Color(0xFF4a9eff), // Accent blue
        color: const Color.fromRGBO(42, 58, 74, 1), // Slightly lighter dark
        animationCurve: Curves.easeInOut,
        animationDuration: const Duration(milliseconds: 600),
        height: 70,
        items: const [
          Icon(Icons.home, color: Color(0xFFe6f3ff)),
          Icon(Icons.assignment, color: Color(0xFFe6f3ff)), // Light text
          Icon(Icons.assessment, color: Color(0xFFe6f3ff)),
          Icon(Icons.person, color: Color(0xFFe6f3ff)),
        ],
        index: _selectedIndex,
        onTap: _onNavigationTap,
      ),
    );
  }
}