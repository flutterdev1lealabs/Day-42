import 'package:http/http.dart' as http;

class NetworkService {
  final String _url = "https://jsonplaceholder.typicode.com/todos";

  // Fetches the raw string from the web
  Future<String> fetchRawTasks() async {
    final response = await http.get(Uri.parse(_url));
    if (response.statusCode == 200) {
      return response.body; // Success: return JSON string
    } else {
      throw Exception("Failed to load"); // Error handling
    }
  }
}