import 'dart:convert';
import 'package:drinks_and_cocktails_mobile_app/modules/services/networks/constants.dart';
import 'package:http/http.dart' as http;

class ApiClient {
  Future<Map<String, dynamic>> get(String endpoint) async {
    try {
      final res = await http.get(Uri.parse(AppConstants.baseUrl + endpoint));
      if (res.statusCode == 200) {
        return jsonDecode(res.body);
      } else {
        throw Exception("Failed to load data: ${res.statusCode}");
      }
    } catch (e) {     
      throw Exception("Network error: $e");
    }
  }
   
  
}
