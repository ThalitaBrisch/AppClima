import 'package:flutter/material.dart';
import 'pages/tela_clima.dart';

void main() {
  runApp(const ClimaAgoraApp());
}

class ClimaAgoraApp extends StatelessWidget {
  const ClimaAgoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Clima Agora',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const TelaClima(),
    );
  }
}
