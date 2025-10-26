import 'package:flutter/material.dart';
import 'routes.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';

// NOTE: Per user request, the API key below is stored locally for this test app.
// This is insecure for production. Only use it because this app will not be shared.
const String _embeddedGeminiKey = 'AIzaSyAKmxOUPbxXVXtPxDnR6YKMZOIxtRSL1V4';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase
  await Firebase.initializeApp();
  
  final prefs = await SharedPreferences.getInstance();
  // If no key already set, write the embedded key
  if ((prefs.getString('gemini_api_key') ?? '').isEmpty) {
    await prefs.setString('gemini_api_key', _embeddedGeminiKey);
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Auth Flow',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/',
      routes: appRoutes,
    );
  }
}
