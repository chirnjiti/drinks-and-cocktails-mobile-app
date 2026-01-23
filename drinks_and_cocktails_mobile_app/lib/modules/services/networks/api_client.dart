import 'package:drinks_and_cocktails_mobile_app/modules/services/networks/constants.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get_connect/connect.dart';

class ApiClient extends GetConnect {
  @override
  void onInit() {
    debugPrint("ApiClient onInit called");
    httpClient.baseUrl = AppConstants.baseUrl;
    super.onInit();
  }

  Future<Map<String, dynamic>> getRequest(String endpoint) async {
   

    final response = await get(endpoint);

    debugPrint("Base Url $baseUrl");
    debugPrint("Endpoint $endpoint");

    if (response.statusCode == 200 && response.body != null) {
      return response.body as Map<String, dynamic>;
    } else {
      throw Exception("Failed: ${response.statusCode}");
    }
  }
}
