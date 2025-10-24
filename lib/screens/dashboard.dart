import 'package:flutter/material.dart';
import '../widgets/card.dart';
import '../widgets/shared_layout.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late List<AnimationController> _cardControllers;
  late List<Animation<Offset>> _cardAnimations;

  @override
  void initState() {
    super.initState();
    
    // Fade animation for the header
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    );

    // Staggered animations for cards
    _cardControllers = List.generate(
      6,
      (index) => AnimationController(
        duration: const Duration(milliseconds: 600),
        vsync: this,
      ),
    );

    _cardAnimations = _cardControllers.map((controller) {
      return Tween<Offset>(
        begin: const Offset(0, 0.3),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: controller,
        curve: Curves.easeOutCubic,
      ));
    }).toList();

    // Start animations with stagger
    _fadeController.forward();
    for (int i = 0; i < _cardControllers.length; i++) {
      Future.delayed(Duration(milliseconds: 100 * i), () {
        if (mounted) _cardControllers[i].forward();
      });
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    for (var controller in _cardControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SharedLayout(
      currentIndex: 0,
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.fromARGB(255, 9, 27, 51),
              Color.fromARGB(255, 9, 27, 51), // Slightly lighter dark
            ],
          ),
        ),

        child: Padding(
          padding: const EdgeInsets.only(top: 50, left: 20, right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 20),

              FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(-0.2, 0),
                    end: Offset.zero,
                  ).animate(CurvedAnimation(
                    parent: _fadeController,
                    curve: Curves.easeOut,
                  )),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Welcome User',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Good morning! Here\'s your overview',
                              style: TextStyle(
                                color: Color(0xFFb8c5d1),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: SlideTransition(
                      position: _cardAnimations[0],
                      child: FadeTransition(
                        opacity: _cardControllers[0],
                        child: const CustomCard(
                          title: 'Assignments',
                          value: '8',
                          subtitle: '3 pending',
                          icon: Icons.assignment,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SlideTransition(
                      position: _cardAnimations[1],
                      child: FadeTransition(
                        opacity: _cardControllers[1],
                        child: const CustomCard(
                          title: 'Grades',
                          value: 'A+',
                          subtitle: 'Average score',
                          icon: Icons.grade,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: SlideTransition(
                      position: _cardAnimations[2],
                      child: FadeTransition(
                        opacity: _cardControllers[2],
                        child: const CustomCard(
                          title: 'Attendance',
                          value: '95%',
                          subtitle: 'This month',
                          icon: Icons.present_to_all,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SlideTransition(
                      position: _cardAnimations[3],
                      child: FadeTransition(
                        opacity: _cardControllers[3],
                        child: const CustomCard(
                          title: 'Deadlines',
                          value: '5',
                          subtitle: 'This week',
                          icon: Icons.schedule,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 19),
              FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Upcoming Assignments', style: TextStyle(fontSize: 14,color: Color.fromARGB(255, 255, 255, 255))),
                    SizedBox(height: 10),
                    SlideTransition(
                      position: _cardAnimations[4],
                      child: FadeTransition(
                        opacity: _cardControllers[4],
                        child: Row(
                          children: [
                            Expanded(
                              child: CustomCard(
                                title: ' Assignment',
                                value: '0%',
                                subtitle: 'This week',
                                icon: Icons.schedule,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10,),
                    SlideTransition(
                      position: _cardAnimations[5],
                      child: FadeTransition(
                        opacity: _cardControllers[5],
                        child: Row(
                          children: [
                            Expanded(
                              child: CustomCard(
                                title: ' Assignment',
                                value: '0%',
                                subtitle: '2 Days',
                                icon: Icons.schedule,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
