// PR test: home page update
import 'package:flutter/material.dart';
import 'package:barangay_resident_app/status_page.dart';
import '../request/request_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Colors.grey[200], // Mas dark gamay para maklaro ang White Sheet
      // --- APP BAR / HEADER ---
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        toolbarHeight: 80,
        title: Row(
          children: [
            Image.asset('assets/Logo.png', height: 45),
            const SizedBox(width: 12),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // REVISED: Gibalik sa saktong kadako (dili na OA)
                Text(
                  "Hello, Guest!",
                  style: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.w800, // Bold gihapon para klaro
                    fontSize: 20, // Sakto na nga size (readable)
                  ),
                ),
                Text(
                  "Welcome to BarangayConnect",
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ],
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.search, color: Colors.black87, size: 28),
          ),
        ],
      ),

      // --- BODY ---
      body: Column(
        children: [
          // --- HERO SECTION (With Active Users & Fixed Buttons) ---
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.brown[400],
                borderRadius: BorderRadius.circular(20),
                image: const DecorationImage(
                  image: AssetImage('assets/barangay_bg.jpg'),
                  fit: BoxFit.cover,
                  opacity: 0.5,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Location Row
                  const Row(
                    children: [
                      Icon(Icons.location_on, color: Colors.orange, size: 28),
                      SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          "Barangay Dumoy",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            shadows: [
                              Shadow(blurRadius: 2, color: Colors.black),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Text(
                    "Toril District, Davao City",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // RESTORED: Active Users Display
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.people, color: Colors.white, size: 16),
                        SizedBox(width: 5),
                        Text(
                          "19,636 Active Users", // Total Registered users
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // BUTTONS (Fixed Layout para dili mag-Caution/Overflow)
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween, // I-space og tarong
                    children: [
                      // 1. Request
                      Expanded(
                        // Gamit og Expanded para mo-adjust sa screen size
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const RequestPage(),
                              ),
                            );
                          },
                          child: _buildHeroButton(Icons.add_circle, "Request"),
                        ),
                      ),

                      const SizedBox(width: 8), // Spacing between buttons
                      // 2. Report
                      Expanded(
                        child: _buildHeroButton(Icons.report_problem, "Report"),
                      ),

                      const SizedBox(width: 8),

                      // 3. Status
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const StatusPage(),
                              ),
                            );
                          },
                          child: _buildHeroButton(
                            Icons.track_changes,
                            "Status",
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // --- TABS ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                _buildTabButton("Events", true),
                _buildTabButton("Posts", false),
                _buildTabButton("News", false),
              ],
            ),
          ),

          const SizedBox(height: 15),

          // --- SCROLLABLE CONTENT (WHITE SHEET) ---
          Expanded(
            child: Container(
              width: double.infinity,
              // KANI: White background nga naay shadow para maklaro vs sa Grey background
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -2), // Shadow pataas
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(top: 25, bottom: 25),
                  child: Column(
                    children: [
                      // 1. Health Section
                      _buildSectionHeader(
                        "Health & Cleanliness Events",
                      ), // Giklaro nga Events
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.only(left: 16),
                        child: Row(
                          children: [
                            _buildCardItem(
                              "No posted events",
                              Colors.grey[100]!,
                            ),
                            _buildCardItem(
                              "No posted events",
                              Colors.grey[100]!,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      // 2. Recreation Section
                      _buildSectionHeader("Sports & Recreation Events"),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.only(left: 16),
                        child: Row(
                          children: [
                            _buildCardItem(
                              "No posted events",
                              Colors.grey[100]!,
                            ),
                            _buildCardItem(
                              "No posted events",
                              Colors.grey[100]!,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      // 3. Education Section
                      _buildSectionHeader("Skills & Education Events"),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.only(left: 16),
                        child: Row(
                          children: [
                            _buildCardItem(
                              "No posted events",
                              Colors.grey[100]!,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 60),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),

      // --- BOTTOM NAVIGATION BAR ---
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(16),
        height: 80,
        decoration: BoxDecoration(
          color: Colors.orange,
          borderRadius: BorderRadius.circular(40),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Icon(Icons.home_rounded, color: Colors.black, size: 42),
            Icon(Icons.forum_rounded, color: Colors.black54, size: 36),
            Icon(
              Icons.notifications_active_rounded,
              color: Colors.black54,
              size: 36,
            ),
            Icon(Icons.person_rounded, color: Colors.black54, size: 38),
          ],
        ),
      ),
    );
  }

  // --- HELPER WIDGETS ---

  Widget _buildHeroButton(IconData icon, String label) {
    return Container(
      // Fixed height para pantay sila tanan
      height: 45,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center, // Center content
        children: [
          Icon(icon, size: 20, color: Colors.brown[800]),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 13, // Sakto ra nga size para dili mo-overflow
              color: Colors.brown[900],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton(String text, bool isActive) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isActive
              ? Colors.orange
              : Colors.white, // White inactive para klaro
          borderRadius: BorderRadius.circular(15),
          border: isActive
              ? null
              : Border.all(color: Colors.grey.shade300, width: 1),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: isActive ? Colors.white : Colors.grey[700],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 5),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 20, // Sakto ra, readable
            fontWeight: FontWeight.w900,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }

  Widget _buildCardItem(String title, Color color) {
    return Container(
      width: 150,
      height: 110,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.grey.shade300,
        ), // Border para maklaro ang card
      ),
      child: Center(
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: Colors.grey[600],
          ),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
