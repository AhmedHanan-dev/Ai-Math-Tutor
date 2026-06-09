import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  Map<String, String> get _headers {
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
  }

  // SOLVE TEXT PROBLEM
  Future<Map<String, dynamic>> solveText(String question,
      {String educationLevel = 'high_school'}) async {
    final response = await http.post(
      Uri.parse(ApiConstants.solveText),
      headers: _headers,
      body: jsonEncode({
        'question': question,
        'education_level': educationLevel,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Solve failed: ${response.body}');
    }
  }

  // SOLVE IMAGE - WEB COMPATIBLE
  Future<Map<String, dynamic>> solveImageBytes(
      Uint8List imageBytes, String filename,
      {String educationLevel = 'high_school'}) async {
    try {
      final base64Image = base64Encode(imageBytes);

      final response = await http.post(
        Uri.parse(ApiConstants.solveImage),
        headers: _headers,
        body: jsonEncode({
          'image_base64': base64Image,
          'filename': filename,
          'education_level': educationLevel,
        }),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Image solve failed: ${response.body}');
      }
    } catch (e) {
      throw Exception('Image upload error: $e');
    }
  }

  // SOLVE PDF - WEB COMPATIBLE
  Future<Map<String, dynamic>> solvePdfBytes(
      Uint8List pdfBytes, String filename,
      {String educationLevel = 'high_school'}) async {
    try {
      final base64Pdf = base64Encode(pdfBytes);

      final response = await http.post(
        Uri.parse(ApiConstants.solvePdf),
        headers: _headers,
        body: jsonEncode({
          'pdf_base64': base64Pdf,
          'filename': filename,
          'education_level': educationLevel,
        }),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('PDF solve failed: ${response.body}');
      }
    } catch (e) {
      throw Exception('PDF upload error: $e');
    }
  }

  // HISTORY
  Future<List<dynamic>> getHistory() async {
    final response = await http.get(
      Uri.parse(ApiConstants.history),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load history: ${response.body}');
    }
  }

  // HELP CENTER
  Future<Map<String, dynamic>> getHelp() async {
    final response = await http.get(
      Uri.parse(ApiConstants.help),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load help: ${response.body}');
    }
  }
}
