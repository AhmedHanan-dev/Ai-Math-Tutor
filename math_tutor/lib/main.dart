import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:math_tutor/app.dart';
import 'package:math_tutor/core/providers/saved_answers_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SavedAnswersProvider()),
      ],
      child: const AIMathTutorApp(),
    ),
  );
}
