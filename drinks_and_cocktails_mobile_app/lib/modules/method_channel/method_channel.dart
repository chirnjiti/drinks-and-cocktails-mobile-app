import 'package:drinks_and_cocktails_mobile_app/modules/services/method_service.dart';
import 'package:flutter/material.dart';

class BatteryPage extends StatefulWidget {
  @override
  State<BatteryPage> createState() => _BatteryPageState();
}

class _BatteryPageState extends State<BatteryPage> {
  String battery = "Unknown";

  Future<void> _getBattery() async {
    final level = await BatteryService.getBatteryLevel();
    setState(() {
      battery = "$level%";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("MethodChannel Demo")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Battery Level: $battery"),
            ElevatedButton(
              onPressed: _getBattery,
              child: const Text("Get Battery"),
            ),
          ],
        ),
      ),
    );
  }
}