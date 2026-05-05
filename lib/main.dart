import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/products_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: 'AIzaSyD7J1m-3CzzUMd8KBbxBJNse5ydiGpxISs',
      appId: '1:311429330534:web:a5cb60abb269e5d12a5fa7',
      messagingSenderId: '311429330534',
      projectId: 'dbcrudheladeria',
      authDomain: 'dbcrudheladeria.firebaseapp.com',
      storageBucket: 'dbcrudheladeria.firebasestorage.app',
    ),
  );
  
  runApp(const CrudHeladeriaApp());
}

class CrudHeladeriaApp extends StatelessWidget {
  const CrudHeladeriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '🍦 Heladería CRUD',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.pink,
        useMaterial3: true,
      ),
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.active) {
            if (snapshot.hasData) {
              return const HomeScreen();
            }
            return const LoginScreen();
          }
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        },
      ),
    );
  }
}
