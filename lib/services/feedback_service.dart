import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '/models/feedback.dart' as model;

class FeedbackService {
  Future<List<model.Feedback>> loadFeedback() async {
    await Future.delayed(const Duration(seconds: 2));

    final String jsonString = await rootBundle.loadString(
      'assets/data/feedback.json',
    );
    final List rawData = json.decode(jsonString);

    return rawData.map((item) => model.Feedback.fromJson(item)).toList();
  }
}
