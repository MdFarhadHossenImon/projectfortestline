import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import '../models/quiz_model.dart';

class QuizService {
  static const String apiUrl = String.fromEnvironment(
    'QUIZ_API_URL',
    defaultValue: 'https://api.jsonserve.com/Uw5CrX',
  );

  /// Loads the quiz from the API, or the bundled one if the API is not working.
  Future<QuizModel> fetchQuizData() async {
    try {
      final response = await http
          .get(Uri.parse(apiUrl))
          .timeout(const Duration(seconds: 8));

      if (response.statusCode != 200) {
        throw Exception('The server answered ${response.statusCode}');
      }
      return QuizModel.fromJson(json.decode(response.body));
    } catch (error) {
      debugPrint('Using the sample quiz: $error');
      return QuizModel.fromJson(
        json.decode(await rootBundle.loadString('assets/sample_quiz.json')),
      );
    }
  }

  static void showErrorDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Error'),
        content: const Text('Something went wrong. Please try again later.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
