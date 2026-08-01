import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '/models/program.dart';

class ProgramService {
  Future<List<Program>> loadPrograms() async {
    await Future.delayed(const Duration(seconds: 2));

    final String jsonString = await rootBundle.loadString(
      'assets/data/program.json',
    );
    final List rawData = json.decode(jsonString);

    return rawData.map((item) => Program.fromJson(item)).toList();
  }
}
