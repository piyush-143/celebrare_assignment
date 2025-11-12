import 'package:celebrare_assignment/view/home_view.dart';
import 'package:celebrare_assignment/view_model/font_style_provider.dart';
import 'package:celebrare_assignment/view_model/history_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => HistoryProvider()),

        ChangeNotifierProxyProvider<HistoryProvider, FontStyleProvider>(
          create: (context) {
            final history = context.read<HistoryProvider>();
            final fontStyle = FontStyleProvider(history);
            history.setFontStyleProvider(fontStyle);
            return fontStyle;
          },

          update: (context, history, fontStyle) => fontStyle!,
        ),
      ],
      child: MaterialApp(
        title: 'Celebrare Assignment',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        debugShowCheckedModeBanner: false,
        home: SafeArea(child: const HomeView()),
      ),
    );
  }
}
