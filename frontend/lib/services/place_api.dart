import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/place.dart';

class PlaceApi {
  PlaceApi({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;
  // Chrome/iOS simulator access the local Spring Boot server via localhost.
  // Android Emulator should use http://10.0.2.2:8080 instead.
  static const _endpoint = 'http://localhost:8080/api/place/getAllPlace';

  Future<List<Place>> getAllPlace() async {
    final response = await _client.get(Uri.parse(_endpoint));
    if (response.statusCode != 200) {
      throw Exception('Unable to load destinations (${response.statusCode})');
    }
    final decoded = jsonDecode(response.body) as List<dynamic>;
    return decoded
        .map((item) => Place.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
