import 'package:flutter/material.dart';
import 'package:animations/animations.dart';
import '../widgets/shared_layout.dart';
import 'assignment_detail.dart';

class Assignments extends StatefulWidget {
  const Assignments({super.key});

  @override
  State<Assignments> createState() => _AssignmentsState();
}

class _AssignmentsState extends State<Assignments> with TickerProviderStateMixin {
  int _selectedTabIndex = 1; // "Due Soon" is selected by default

  final List<String> _tabs = ['All', 'Due Soon', 'Overdue', 'Complete'];
  
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late List<AnimationController> _cardControllers;
  late List<Animation<Offset>> _cardAnimations;

  @override
  void initState() {
    super.initState();
    
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    );

    // Create animations for assignment cards
    _cardControllers = List.generate(
      4,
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

  void _onTabChanged(int index) {
    setState(() {
      _selectedTabIndex = index;
    });
    // Replay card animations on tab change
    for (var controller in _cardControllers) {
      controller.reset();
      controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SharedLayout(
      currentIndex: 1,
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              //Color.fromARGB(255, 3, 10, 17),
             Color.fromARGB(255, 9, 27, 51),
              Color.fromARGB(255, 9, 27, 51), // Dark background
              //Color.fromARGB(255, 255, 255, 255), // Slightly lighter dark
            ],
          ),
        ),
        child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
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
                  child: const Text(
                    'Assignments',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              
              // Tab Bar
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _tabs.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () => _onTabChanged(index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        margin: const EdgeInsets.only(right: 16),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: _selectedTabIndex == index 
                              ? Colors.white 
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                          border: _selectedTabIndex == index 
                              ? null 
                              : Border.all(color: Colors.white.withOpacity(0.3)),
                        ),
                        child: AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 300),
                          style: TextStyle(
                            color: _selectedTabIndex == index 
                                ? const Color(0xFF1a2a3a) 
                                : Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                          child: Text(_tabs[index]),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 30),
              
              // Assignment Cards
              Expanded(
                child: ListView(
                  children: [
                     // Essay Draft Card
                     SlideTransition(
                       position: _cardAnimations[0],
                       child: FadeTransition(
                         opacity: _cardControllers[0],
                         child: OpenContainer(
                           closedElevation: 0,
                           openElevation: 0,
                           closedColor: Colors.transparent,
                           openColor: const Color.fromARGB(255, 9, 27, 51),
                           middleColor: const Color.fromARGB(255, 9, 27, 51),
                           transitionDuration: const Duration(milliseconds: 500),
                           transitionType: ContainerTransitionType.fade,
                           openBuilder: (context, action) => const AssignmentDetail(
                             title: 'Essay Draft',
                             description: 'Complete a 5-paragraph essay on the theme of "The Great Gatsby". Include an introduction, three body paragraphs with supporting evidence, and a conclusion. Focus on symbolism and character development.',
                             progress: 0.6,
                             subject: '10th Grade English',
                             dueDate: 'March 15, 2024',
                           ),
                           closedBuilder: (context, action) => Container(
                             margin: const EdgeInsets.only(bottom: 20),
                             decoration: BoxDecoration(
                               color: const Color(0xFF2a3a4a),
                               borderRadius: BorderRadius.circular(16),
                             ),
                             child: Padding(
                               padding: const EdgeInsets.all(24),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                       const Icon(
                                         Icons.access_time,
                                         color: Color(0xFF4a9eff),
                                         size: 24,
                                       ),
                                       const SizedBox(width: 12),
                                       const Expanded(
                                         child: Text(
                                           'Essay Draft - 10th Grade English',
                                           style: TextStyle(
                                             color: Colors.white,
                                             fontSize: 18,
                                             fontWeight: FontWeight.w600,
                                           ),
                                         ),
                                       ),
                                      Row(
                                        children: [
                                           Icon(
                                             Icons.calendar_today,
                                             color: Colors.white.withOpacity(0.7),
                                             size: 20,
                                           ),
                                           const SizedBox(width: 6),
                                          
                                        ],
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  TweenAnimationBuilder<double>(
                                    tween: Tween(begin: 0.0, end: 0.6),
                                    duration: const Duration(milliseconds: 1200),
                                    curve: Curves.easeInOut,
                                    builder: (context, value, child) {
                                      return LinearProgressIndicator(
                                        value: value,
                                        backgroundColor: Colors.white.withOpacity(0.2),
                                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF4a9eff)),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                         ),
                       ),
                     ),

                    // AP English Writing Card
                    SlideTransition(
                      position: _cardAnimations[1],
                      child: FadeTransition(
                        opacity: _cardControllers[1],
                        child: OpenContainer(
                          closedElevation: 0,
                          openElevation: 0,
                          closedColor: Colors.transparent,
                          openColor: const Color.fromARGB(255, 9, 27, 51),
                          middleColor: const Color.fromARGB(255, 9, 27, 51),
                          transitionDuration: const Duration(milliseconds: 500),
                          transitionType: ContainerTransitionType.fade,
                          openBuilder: (context, action) => const AssignmentDetail(
                            title: 'AP English Writing',
                            description: 'Write a critical analysis essay examining rhetorical strategies in Martin Luther King Jr.\'s "Letter from Birmingham Jail". Analyze ethos, pathos, and logos with specific textual evidence.',
                            progress: 0.97,
                            subject: 'AP English Language',
                            dueDate: 'March 10, 2024',
                          ),
                          closedBuilder: (context, action) => Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            decoration: BoxDecoration(
                              color: const Color(0xFF2a3a4a),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.access_time,
                                        color: Color(0xFF4a9eff),
                                        size: 20,
                                      ),
                                      const SizedBox(width: 8),
                                      const Expanded(
                                        child: Text(
                                          'AP English Writing',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      const Text(
                                        '97% Complete',
                                        style: TextStyle(
                                          color: Color(0xFF4a9eff),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Icon(
                                        Icons.calendar_today,
                                        color: Colors.white.withOpacity(0.7),
                                        size: 16,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  TweenAnimationBuilder<double>(
                                    tween: Tween(begin: 0.0, end: 0.97),
                                    duration: const Duration(milliseconds: 1200),
                                    curve: Curves.easeInOut,
                                    builder: (context, value, child) {
                                      return LinearProgressIndicator(
                                        value: value,
                                        backgroundColor: Colors.white.withOpacity(0.2),
                                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF4a9eff)),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Creative Writing Card
                    SlideTransition(
                      position: _cardAnimations[2],
                      child: FadeTransition(
                        opacity: _cardControllers[2],
                        child: Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2a3a4a),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.access_time,
                                  color: const Color(0xFF4a9eff),
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                const Expanded(
                                  child: Text(
                                    'Creative Writing - Short Story',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                const Text(
                                  '50% Complete',
                                  style: TextStyle(
                                    color: Color(0xFF4a9eff),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Icon(
                                  Icons.calendar_today,
                                  color: Colors.white.withOpacity(0.7),
                                  size: 16,
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0.0, end: 0.5),
                              duration: const Duration(milliseconds: 1200),
                              curve: Curves.easeInOut,
                              builder: (context, value, child) {
                                return LinearProgressIndicator(
                                  value: value,
                                  backgroundColor: Colors.white.withOpacity(0.2),
                                  valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF4a9eff)),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                        ),
                      ),

                    // Overdue Math Homework Card
                    SlideTransition(
                      position: _cardAnimations[3],
                      child: FadeTransition(
                        opacity: _cardControllers[3],
                        child: Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2a3a4a),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.access_time,
                                  color: Colors.red,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                const Expanded(
                                  child: Text(
                                    'Math Homework - Short Story',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Icon(
                                  Icons.calendar_today,
                                  color: Colors.white.withOpacity(0.7),
                                  size: 16,
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Overdue',
                              style: TextStyle(
                                color: Colors.red,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: TweenAnimationBuilder<double>(
                                    tween: Tween(begin: 0.0, end: 0.0),
                                    duration: const Duration(milliseconds: 1200),
                                    curve: Curves.easeInOut,
                                    builder: (context, value, child) {
                                      return LinearProgressIndicator(
                                        value: value,
                                        backgroundColor: Colors.white.withOpacity(0.2),
                                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF4a9eff)),
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  '0% Complete',
                                  style: TextStyle(
                                    color: Color(0xFF4a9eff),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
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
      ),
    );
  }
}