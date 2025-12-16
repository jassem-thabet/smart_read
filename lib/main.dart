import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'providers/book_provider.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialisation de Hive (base de données locale)
  await Hive.initFlutter();
  await Hive.openBox('favorites');
  await Hive.openBox('search_history');
  await Hive.openBox('users');
  await Hive.openBox('session');

  // 🔴 SOLUTION 2 : Forcer login à chaque démarrage
  await Hive.box('session').delete('loggedIn');

  runApp(const SmartReadApp());
}

class SmartReadApp extends StatelessWidget {
  const SmartReadApp({super.key});

  @override
  Widget build(BuildContext context) {
    final sessionBox = Hive.box('session');
    final bool isLoggedIn =
    sessionBox.get('loggedIn', defaultValue: false);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BookProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'SmartRead',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
          ),
          useMaterial3: true,
        ),
        home: isLoggedIn
            ? const HomeScreen()
            : const LoginScreen(),
      ),
    );
  }
}
