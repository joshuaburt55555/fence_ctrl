// blynk_service.dart
import 'package:http/http.dart' as http;

class BlynkService {
  final String token;
  final String baseUrl;

  BlynkService({required this.token})
      : baseUrl = 'https://blynk.cloud/external/api';

  Future<void> updatePin(String pin, bool value) async {
    final url = Uri.parse('$baseUrl/update?token=$token&$pin=${value ? 1 : 0}');
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to update Blynk pin $pin: ${response.body}');
    }
  }

  Future<bool> readPin(String pin) async {
    final url = Uri.parse('$baseUrl/get?token=$token&$pin');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return response.body == '1';
    } else {
      throw Exception('Failed to read Blynk pin $pin: ${response.body}');
    }
  }
}
