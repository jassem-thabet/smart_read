import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late Box usersBox;
  late Box sessionBox;
  late Box favoritesBox;
  late Box searchHistoryBox;

  String userName = '';
  String userEmail = '';

  @override
  void initState() {
    super.initState();
    usersBox = Hive.box('users');
    sessionBox = Hive.box('session');
    favoritesBox = Hive.box('favorites');
    searchHistoryBox = Hive.box('search_history');

    // Récupérer l'utilisateur connecté
    final userEmailKey = sessionBox.get('currentUserEmail');
    if (userEmailKey != null && usersBox.containsKey(userEmailKey)) {
      final user = usersBox.get(userEmailKey);
      userName = user['name'] ?? '';
      userEmail = user['email'] ?? '';
    }
  }

  void logout() {
    sessionBox.delete('loggedIn');
    sessionBox.delete('currentUserEmail');

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('👤 Profil'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Déconnexion',
            onPressed: logout,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Info utilisateur
              Text(
                'Nom : $userName',
                style: const TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                'Email : $userEmail',
                style: const TextStyle(fontSize: 16),
              ),
              const Divider(height: 30, thickness: 1),

              // Historique des recherches
              const Text(
                'Historique des recherches',
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              if (searchHistoryBox.isEmpty)
                const Text('Aucune recherche pour le moment.')
              else
                Wrap(
                  spacing: 6,
                  children: searchHistoryBox.keys.map((key) {
                    return Chip(label: Text(key.toString()));
                  }).toList(),
                ),
              const Divider(height: 30, thickness: 1),

              // Favoris
              const Text(
                'Favoris',
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              if (favoritesBox.isEmpty)
                const Text('Aucun favori pour le moment.')
              else
                Column(
                  children: favoritesBox.values.map((value) {
                    return ListTile(
                      leading: const Icon(Icons.book),
                      title: Text(value.toString()),
                    );
                  }).toList(),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
