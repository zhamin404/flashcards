import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'theme/app_theme.dart';
import 'data/app_database.dart';

void main(){
  
  runApp(const ProviderScope(child: App()));
}





class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flashcards',
      theme: buildAppTheme(),
      home: Scaffold(
        body: Center(
          child: Text(
            'Сегодня',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
      ),
    );
  }
}