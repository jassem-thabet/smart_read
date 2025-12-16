import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late Box favoritesBox;

  @override
  void initState() {
    super.initState();
    favoritesBox = Hive.box('favorites');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('❤️ Mes Favoris'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever),
            tooltip: 'Tout supprimer',
            onPressed: () {
              favoritesBox.clear();
              setState(() {});
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Tous les favoris ont été supprimés')),
              );
            },
          ),
        ],
      ),
      body: favoritesBox.isEmpty
          ? const Center(
        child: Text(
          'Aucun livre dans les favoris',
          style: TextStyle(fontSize: 16),
        ),
      )
          : ListView.builder(
        itemCount: favoritesBox.length,
        itemBuilder: (context, index) {
          final key = favoritesBox.keyAt(index);
          final value = favoritesBox.get(key);

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 3,
            child: ListTile(
              leading: value['thumbnail'] != ''
                  ? ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.network(
                  value['thumbnail'],
                  width: 50,
                  fit: BoxFit.cover,
                ),
              )
                  : const Icon(Icons.book, size: 40),
              title: Text(value['title']),
              subtitle: Text(value['author']),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  favoritesBox.delete(key);
                  setState(() {});
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Livre supprimé des favoris')),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
