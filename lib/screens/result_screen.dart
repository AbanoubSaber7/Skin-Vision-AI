import 'package:flutter/material.dart';
import 'dart:io';

class ResultScreen extends StatelessWidget {
  final File image;
  final List results;

  const ResultScreen({super.key, required this.image, required this.results});

  // Modern Medical Recommendations
  String getRecommendation(String label) {
    if (label.toLowerCase().contains("malignant")) {
      return "URGENT: High-risk indicators detected. We strongly recommend scheduling a clinical examination with a dermatologist immediately for a professional biopsy.";
    } else if (label.toLowerCase().contains("benign")) {
      return "REASSURING: The lesion appears to be benign. However, continue to monitor for any changes in size, color, or shape (ABCDE rule) and consult a doctor if you notice evolution.";
    } else {
      return "INCONCLUSIVE: The image quality might be low. Please ensure bright lighting and steady focus, or consult a specialist if you have concerns.";
    }
  }

  @override
  Widget build(BuildContext context) {
    final String label = results.isNotEmpty ? results[0]['label'] : "Unknown";
    final double confidence = results.isNotEmpty ? (results[0]['confidence'] * 100) : 0.0;
    final bool isMalignant = label.toLowerCase().contains("malignant");
    final Color statusColor = isMalignant ? const Color(0xFFE53935) : const Color(0xFF43A047);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFB), // Soft medical background
      appBar: AppBar(
        title: const Text("Analysis Report",
            style: TextStyle(fontWeight: FontWeight.w600, letterSpacing: 1.2)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black87,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),

            // 1. Image Preview Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  )
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.file(image, height: 280, width: double.infinity, fit: BoxFit.cover),
              ),
            ),

            const SizedBox(height: 25),

            // 2. Results Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Condition:", style: TextStyle(fontSize: 16, color: Colors.grey)),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: statusColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            label.toUpperCase(),
                            style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Confidence Level:", style: TextStyle(fontSize: 16, color: Colors.grey)),
                        Text("${confidence.toStringAsFixed(1)}%",
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    LinearProgressIndicator(
                      value: confidence / 100,
                      backgroundColor: Colors.teal.withOpacity(0.1),
                      color: Colors.teal,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 3. Recommendation Card (Modern Style)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isMalignant
                        ? [const Color(0xFFFFEBEE), Colors.white]
                        : [const Color(0xFFE8F5E9), Colors.white],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: statusColor.withOpacity(0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(isMalignant ? Icons.gpp_maybe_rounded : Icons.verified_user_rounded, color: statusColor),
                        const SizedBox(width: 10),
                        Text("Medical Guidance",
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: statusColor)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      getRecommendation(label),
                      style: const TextStyle(fontSize: 15, height: 1.6, color: Colors.black87),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // 4. Action Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 0,
                  ),
                  child: const Text("New Assessment",
                      style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // 5. Professional Disclaimer
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                "DISCLAIMER: This diagnostic tool uses Artificial Intelligence for screening purposes. It does not replace professional medical judgment or laboratory tests.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.w300),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}