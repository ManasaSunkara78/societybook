import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:societybook/controller/notice_controller.dart';

class DashboardPage extends StatelessWidget {
  final NoticeController controller = Get.put(NoticeController());

  DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: _buildBottomNavigationBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Time & Header Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "10:08",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87),
                  ),
                  const CircleAvatar(
                    radius: 22,
                    backgroundImage: AssetImage('assets/society_logo.png'),
                  ),
                ],
              ),
              const SizedBox(height: 15),

              // Welcome Message
              const Text(
                "Welcome Rajesh!",
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.orangeAccent),
              ),
              const SizedBox(height: 4),
              const Text(
                "Here's a summary of your society's activities.",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 20),

              // Summary Cards (Grid)
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  _buildSummaryCard(
                      "Pending Maintenance", "Bills to be paid", "0", Icons.receipt),
                  _buildSummaryCard("Open Complaints", "Active issues", "0",
                      Icons.warning_amber_rounded),
                  _buildSummaryCard("Latest Notices", "Recent updates", "1",
                      Icons.campaign),
                  _buildSummaryCard("Upcoming Events", "Fun activities planned",
                      "0", Icons.calendar_today),
                ],
              ),

              const SizedBox(height: 25),
              const Text(
                "Recent Activities",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87),
              ),
              const SizedBox(height: 10),

              // Recent Activities List
              
              
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryCard(
      String title, String subtitle, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(1, 2),
          )
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.orangeAccent, size: 32),
          const SizedBox(height: 8),
          Text(title,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 6),
          Text(value,
              style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87)),
        ],
      ),
    );
  }

  Widget _buildActivityCard(String title, String desc, String date) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8F8),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.error, color: Colors.redAccent, size: 28),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                  Text(desc,
                      style: const TextStyle(color: Colors.grey, fontSize: 13)),
                ],
              ),
            ],
          ),
          Text(date,
              style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.orangeAccent,
      unselectedItemColor: Colors.grey,
      currentIndex: 2, // Community tab selected
      items: const [
        BottomNavigationBarItem(
            icon: Icon(Icons.meeting_room_outlined), label: "Book Facility"),
        BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long), label: "Pay Dues"),
        BottomNavigationBarItem(
            icon: Icon(Icons.people), label: "Community"),
        BottomNavigationBarItem(
            icon: Icon(Icons.report_problem), label: "Complaints"),
        BottomNavigationBarItem(
            icon: Icon(Icons.contact_page), label: "Directory"),
      ],
    );
  }
}
