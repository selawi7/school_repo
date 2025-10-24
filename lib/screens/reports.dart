import 'package:flutter/material.dart';
import 'package:animations/animations.dart';
import '../widgets/shared_layout.dart';
import 'report_detail.dart';

class Reports extends StatefulWidget {
  const Reports({super.key});

  @override
  State<Reports> createState() => _ReportsState();
}

class _ReportsState extends State<Reports> with TickerProviderStateMixin {
  int _selectedTabIndex = 0; // "All Reports" is selected by default
  final List<String> _tabs = ['All Reports', 'Behavior', 'Academic', 'Incidents'];

  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late AnimationController _listController;
  late Animation<double> _listAnimation;

  // Sample reports data
  final List<Map<String, dynamic>> _reports = [
    {
      'id': 'R001',
      'type': 'Behavior',
      'title': 'Disruptive Behavior in Class',
      'description': 'Student was talking loudly during math lesson and distracting other students.',
      'date': '2024-01-15',
      'time': '10:30 AM',
      'teacher': 'Ms. Johnson',
      'subject': 'Mathematics',
      'severity': 'Medium',
      'status': 'Active',
    },
    {
      'id': 'R002',
      'type': 'Incident',
      'title': 'Physical Altercation',
      'description': 'Student was involved in a physical fight with another student during lunch break.',
      'date': '2024-01-14',
      'time': '12:15 PM',
      'teacher': 'Mr. Smith',
      'subject': 'Lunch Break',
      'severity': 'High',
      'status': 'Under Review',
    },
    {
      'id': 'R003',
      'type': 'Academic',
      'title': 'Missing Homework',
      'description': 'Student has not submitted homework for the past 3 days in English class.',
      'date': '2024-01-13',
      'time': '2:00 PM',
      'teacher': 'Ms. Davis',
      'subject': 'English',
      'severity': 'Low',
      'status': 'Resolved',
    },
    {
      'id': 'R004',
      'type': 'Behavior',
      'title': 'Inappropriate Language',
      'description': 'Student used inappropriate language towards a classmate.',
      'date': '2024-01-12',
      'time': '11:45 AM',
      'teacher': 'Mr. Wilson',
      'subject': 'Science',
      'severity': 'Medium',
      'status': 'Active',
    },
    {
      'id': 'R005',
      'type': 'Academic',
      'title': 'Poor Test Performance',
      'description': 'Student scored significantly below average on the recent history test.',
      'date': '2024-01-11',
      'time': '3:30 PM',
      'teacher': 'Ms. Brown',
      'subject': 'History',
      'severity': 'Low',
      'status': 'Resolved',
    },
  ];

  Color _getSeverityColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'high':
        return Colors.red;
      case 'medium':
        return Colors.orange;
      case 'low':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  Color _getTypeColor(String type) {
    switch (type.toLowerCase()) {
      case 'behavior':
        return Colors.red;
      case 'incident':
        return Colors.purple;
      case 'academic':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  IconData _getTypeIcon(String type) {
    switch (type.toLowerCase()) {
      case 'behavior':
        return Icons.person_off;
      case 'incident':
        return Icons.warning;
      case 'academic':
        return Icons.school;
      default:
        return Icons.description;
    }
  }

  List<Map<String, dynamic>> get _filteredReports {
    if (_selectedTabIndex == 0) return _reports;
    String filterType = _tabs[_selectedTabIndex];
    return _reports.where((report) => report['type'] == filterType).toList();
  }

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

    _listController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _listAnimation = CurvedAnimation(
      parent: _listController,
      curve: Curves.easeOutCubic,
    );

    _fadeController.forward();
    _listController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _listController.dispose();
    super.dispose();
  }

  void _onTabChanged(int index) {
    setState(() {
      _selectedTabIndex = index;
    });
    _listController.reset();
    _listController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return SharedLayout(
      currentIndex: 2,
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.fromARGB(255, 9, 27, 51),
              Color.fromARGB(255, 9, 27, 51),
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Student Reports',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'View reports from teachers and tutors',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFFb8c5d1),
                          ),
                        ),
                      ],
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
                const SizedBox(height: 20),

                // Reports List
                Expanded(
                  child: _filteredReports.isEmpty
                      ? const Center(
                          child: Text(
                            'No reports found',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                            ),
                          ),
                        )
                      : ListView.builder(
                          itemCount: _filteredReports.length,
                          itemBuilder: (context, index) {
                            final report = _filteredReports[index];
                            return _AnimatedReportCard(
                              report: report,
                              index: index,
                              animation: _listAnimation,
                              getSeverityColor: _getSeverityColor,
                              getTypeColor: _getTypeColor,
                              getTypeIcon: _getTypeIcon,
                            );
                          },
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

class _AnimatedReportCard extends StatelessWidget {
  final Map<String, dynamic> report;
  final int index;
  final Animation<double> animation;
  final Color Function(String) getSeverityColor;
  final Color Function(String) getTypeColor;
  final IconData Function(String) getTypeIcon;

  const _AnimatedReportCard({
    required this.report,
    required this.index,
    required this.animation,
    required this.getSeverityColor,
    required this.getTypeColor,
    required this.getTypeIcon,
  });

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: Offset(0, (0.1 + (index * 0.05)).clamp(0.0, 0.3).toDouble()),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: animation,
          curve: Interval(
            ((index * 0.1).clamp(0.0, 0.5)),
            1.0,
            curve: Curves.easeOutCubic,
          ),
        ),
      ),
      child: FadeTransition(
        opacity: animation,
        child: OpenContainer(
          closedElevation: 0,
          openElevation: 0,
          closedColor: Colors.transparent,
          openColor: const Color.fromARGB(255, 9, 27, 51),
          middleColor: const Color.fromARGB(255, 9, 27, 51),
          transitionDuration: const Duration(milliseconds: 500),
          transitionType: ContainerTransitionType.fade,
          openBuilder: (context, _) => ReportDetail(
            report: report,
            getSeverityColor: getSeverityColor,
            getTypeColor: getTypeColor,
            getTypeIcon: getTypeIcon,
          ),
          closedBuilder: (context, _) => Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: const Color(0xFF2a3a4a),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: getTypeColor(report['type']).withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          getTypeIcon(report['type']),
                          color: getTypeColor(report['type']),
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              report['title'],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${report['teacher']} • ${report['subject']}',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.7),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: getSeverityColor(report['severity']).withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          report['severity'],
                          style: TextStyle(
                            color: getSeverityColor(report['severity']),
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Description
                  Text(
                    report['description'],
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Footer
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.access_time,
                            color: Colors.white.withOpacity(0.6),
                            size: 14,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${report['date']} at ${report['time']}',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.6),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: report['status'] == 'Resolved'
                              ? Colors.green.withOpacity(0.2)
                              : report['status'] == 'Under Review'
                                  ? Colors.orange.withOpacity(0.2)
                                  : Colors.red.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          report['status'],
                          style: TextStyle(
                            color: report['status'] == 'Resolved'
                                ? Colors.green
                                : report['status'] == 'Under Review'
                                    ? Colors.orange
                                    : Colors.red,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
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
    );
  }
}
