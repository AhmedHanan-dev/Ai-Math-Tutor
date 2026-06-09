class ApiConstants {
  static const String baseUrl = 'http://localhost:8000/api/v1';

  static const String login = '$baseUrl/auth/login';
  static const String register = '$baseUrl/auth/register';
  static const String solveText = '$baseUrl/solve/text';
  static const String solveImage = '$baseUrl/solve/image-base64'; // Changed!
  static const String solvePdf = '$baseUrl/solve/pdf-base64'; // Changed!
  static const String history = '$baseUrl/history';
  static const String help = '$baseUrl/help';
}
