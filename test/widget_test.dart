import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:smart_read/main.dart';
import 'package:smart_read/providers/book_provider.dart';

void main() async {
  // Initialisation de Hive pour les tests
  TestWidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('favorites');
  await Hive.openBox('search_history');

  testWidgets('SmartRead HomeScreen smoke test', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => BookProvider()),
        ],
        child: const SmartReadApp(),
      ),
    );

    // Attendre que l'app se construise
    await tester.pumpAndSettle();

    // Vérifie que l'AppBar avec le titre est présent
    expect(find.text('📚 SmartRead'), findsOneWidget);

    // Vérifie que la barre de recherche est présente
    expect(find.byType(TextField), findsOneWidget);

    // Vérifie que la liste des livres affiche le texte par défaut
    expect(find.text('Aucun livre trouvé'), findsOneWidget);

    // Simule une saisie dans la barre de recherche
    await tester.enterText(find.byType(TextField), 'Flutter');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();

    // Comme aucune API n'est appelée dans le test, le texte reste le même
    expect(find.text('Aucun livre trouvé'), findsOneWidget);
  });
}
