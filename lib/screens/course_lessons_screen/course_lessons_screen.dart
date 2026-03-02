import 'package:flutter/material.dart';
import '../../widgets/gradient_appbar.dart';

class LessonContentScreen extends StatelessWidget {
  final String courseTitle;
  final String lessonTitle;
  final String lessonContent;
  final IconData icon;
  final String highlightText;

  const LessonContentScreen({
    super.key,
    required this.courseTitle,
    required this.lessonTitle,
    required this.lessonContent,
    required this.icon,
    required this.highlightText,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GradientAppBar(title: courseTitle),
      backgroundColor: const Color(0xFFF4F6F8),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            // ================= HEADER =================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF1E3AFA),
                    Color(0xFF16A34A),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                lessonTitle,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontFamily: "Outfit",
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ================= CONTENT =================
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Text(
                lessonContent,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.6,
                  fontFamily: "Outfit",
                  color: Colors.black87,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ================= HIGHLIGHT BOX =================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFD1FAE5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Icon(
                    icon,
                    size: 60,
                    color: Colors.green,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    highlightText,
                    style: const TextStyle(
                      fontFamily: "Outfit",
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // ================= BACK BUTTON =================
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  side: BorderSide.none,
                ),
                child: const Text(
                  "Back",
                  style: TextStyle(
                    fontFamily: "Outfit",
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}