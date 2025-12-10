import 'package:flutter/material.dart';
import 'package:screen_protector/screen_protector.dart'; 

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  
  @override
  void initState() {
    super.initState();
    _enableSecureMode();
  }

  Future<void> _enableSecureMode() async {
    await ScreenProtector.preventScreenshotOn();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detalles (Seguro)"),
        backgroundColor: Colors.redAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.privacy_tip, size: 80, color: Colors.orange),
            SizedBox(height: 20),
            Text("Esta información es confidencial."),
            Text("Intenta tomar una captura."),
          ],
        ),
      ),
    );
  }
}