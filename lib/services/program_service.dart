import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/program.dart';

class ProgramService {
  Future<List<Program>> loadPrograms() async {
    // Simulate a small delay, like a real network request
    await Future.delayed(const Duration(seconds: 2));

    final String jsonString = await rootBundle.loadString(
      'assets/programs.json',
    );
    final List rawData = json.decode(jsonString);

    return rawData.map((item) => Program.fromJson(item)).toList();
  }
}
