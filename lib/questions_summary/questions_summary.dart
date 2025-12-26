// StatelessWidget comes from material.dart
import 'package:flutter/material.dart';

// Custom imports
import 'package:flutter_quiz_app/questions_summary/summary_item.dart';

// Creating a StatelessWidget class 
class QuestionsSummary extends StatelessWidget {
  // Constructor
  const QuestionsSummary(this.summaryData, {super.key});

  // Property
  final List<Map<String, Object>> summaryData;
  
  @override
  Widget build(context) {
    return SizedBox(
      height: 375,
      child: SingleChildScrollView(
        child: Column(
          children: summaryData.map((data) {
            return SummaryItem(data: data);
          }).toList(),
        ),
      ),
    );
  }
}
