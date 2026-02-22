import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class GeminiService {

  final String apiKey = dotenv.env['GEMINI_API_KEY']!;


  Future<String> getRecipeResponse(String userMessage) async {

    final url = Uri.parse(
        "https://generativelanguage.googleapis.com/v1beta/models/gemini-3-flash-preview:generateContent?key=$apiKey"
    );

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "system_instruction": {
          "parts": [
            {
              "text":
              "You are a cooking assistant. Only answer questions related to recipes, cooking, ingredients, kitchen tips and food preparation. If user asks anything outside cooking, reply: I can only help with cooking and recipe related questions."
            }
          ]
        },
        "contents": [
          {
            "parts": [
              {"text": userMessage}
            ]
          }
        ]
      }),
    );
    print(response.statusCode);
    print(response.body);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['candidates'][0]['content']['parts'][0]['text'];
    } else {
      return "Something went wrong!";
    }
  }
}