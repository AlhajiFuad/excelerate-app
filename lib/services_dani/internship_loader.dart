import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/internship_model.dart';

Future<List<Internship>> loadDummyInternships() async {
  final String jsonString =
      await rootBundle.loadString('assets/data/dummy_internships.json');
  final List<dynamic> jsonList = jsonDecode(jsonString);
  return jsonList.map((json) => Internship.fromJson(json)).toList();
}

