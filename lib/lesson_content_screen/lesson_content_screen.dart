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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🔵 GRADIENT TITLE CARD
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
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.menu_book, color: Colors.white),
                      const SizedBox(width: 8),
                      Text(
                        courseTitle,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontFamily: "Outfit",
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    lessonTitle,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: "Outfit",
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // CONTENT
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                lessonContent,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.6,
                  fontFamily: "Outfit",
                ),
              ),
            ),

            const SizedBox(height: 20),

            // HIGHLIGHT
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFD1FAE5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Icon(icon, size: 60, color: Colors.green),
                  const SizedBox(height: 10),
                  Text(
                    highlightText,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                      fontFamily: "Outfit",
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}