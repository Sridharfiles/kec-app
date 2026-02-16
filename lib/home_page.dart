import 'package:flutter/material.dart';
import 'utils/typography.dart';
import 'utils/colors.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;  // Default to Home
  final List<Widget> pages = [
    // Home Page Content
    const Center(child: Text("Home Page Content")),
    const Center(child: Text("Search Page Content")),
    const Center(child: Text("Chat Page Content")),
    const Center(child: Text("Profile Page Content")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text("Kec", style: AppTypography.title),
        centerTitle: false,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_currentIndex == 0) ...[
                  // This will show content when Home is selected
                  buildSection(
                    context,
                    "Academic Information",
                    [
                      buildCard("Course Schedules and Syllabi",
                          "assets/images/course_schedule.png"),
                      buildCard("Grade tracking and analysis",
                          "assets/images/grade_tracking.png"),
                    ],
                  ),
                  const SizedBox(height: 16),
                  buildSection(
                    context,
                    "Learning Resources",
                    [
                      buildCard(
                          "Access to eBooks, lecture notes", "assets/images/ebooks.png"),
                      buildCard("Study groups or peer learning",
                          "assets/images/study_group.png"),
                    ],
                  ),
                  const SizedBox(height: 16),
                  buildSection(
                    context,
                    "Extracurriculars",
                    [
                      buildCard("Club Activities and Registration",
                          "assets/images/club_activities.png"),
                      buildCard("Event Calendars", "assets/images/event_calendar.png"),
                      buildCard("On duty permision", "assets/images/on_duty.png"),
                      buildCard("Student activity points", "assets/images/sap.png"),
                    ],
                  ),
                ] else ...[
                  // Other pages content based on the selected index
                  pages[_currentIndex],
                ],
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
          bottomLeft: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;  // Update selected index
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color.fromARGB(255, 37, 34, 34),
          showSelectedLabels: false,
          showUnselectedLabels: false,
          selectedItemColor: const Color.fromARGB(255, 220, 97, 242),  // Purple color for selected icon
          unselectedItemColor: Colors.white,  // White color for unselected icons
          items: [
            BottomNavigationBarItem(
              icon: Center(
                child: Image.asset(
                  'assets/icons/home.png',
                  height: 40,
                  color: _currentIndex == 0
                      ? const Color.fromARGB(255, 220, 97, 242) // Purple color for selected Home icon
                      : Colors.white, // Default color for unselected
                ),
              ),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Center(
                child: Image.asset(
                  'assets/icons/search.png',
                  height: 24,
                  color: _currentIndex == 1
                      ? const Color.fromARGB(255, 220, 97, 242) // Purple color for selected Search icon
                      : Colors.white, // Default color for unselected
                ),
              ),
              label: "Search",
            ),
            BottomNavigationBarItem(
              icon: Center(
                child: Image.asset(
                  'assets/icons/message.png',
                  height: 24,
                  color: _currentIndex == 2
                      ? const Color.fromARGB(255, 220, 97, 242) // Purple color for selected Message icon
                      : Colors.white, // Default color for unselected
                ),
              ),
              label: "Chat",
            ),
            BottomNavigationBarItem(
              icon: Center(
                child: Image.asset(
                  'assets/icons/user.png',
                  height: 24,
                  color: _currentIndex == 3
                      ? const Color.fromARGB(255, 220, 97, 242) // Purple color for selected Profile icon
                      : Colors.white, // Default color for unselected
                ),
              ),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }

  Widget buildSection(BuildContext context, String title, List<Widget> cards) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTypography.sectionHeader,
        ),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: cards
                .map(
                  (card) => Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: card,
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget buildCard(String title, String imagePath) {
    return SizedBox(
      width: 250,
      height: 200,
      child: Card(
        color: AppColors.secondary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12.0),
                topRight: Radius.circular(12.0),
              ),
              child: Image.asset(
                imagePath,
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                title,
                style: AppTypography.cardTitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
