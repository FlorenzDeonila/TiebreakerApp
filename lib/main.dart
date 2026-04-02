import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tiebreakerapp/services/decision_service.dart';
import 'package:tiebreakerapp/screens/home_screens.dart';

void main() => runApp(const TiebreakerApp());

class TiebreakerApp extends StatelessWidget {
  const TiebreakerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DecisionService()),
      ],
      child: MaterialApp(
        title: 'Tiebreaker',
        theme: ThemeData(
          useMaterial3: true,
          // Black seed color generates a monochrome/grayscale Material 3 palette
          colorSchemeSeed: Colors.black,
          brightness: Brightness.light,
        ),
        home: HomeScreen(),
      ),
    );
  }
}