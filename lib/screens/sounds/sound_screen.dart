import 'package:asistent_asistencia/screens/custom_app/custom_app_bar.dart';
import 'package:flutter/material.dart';

class SoundScreen extends StatefulWidget {
  const SoundScreen({super.key});

  @override
  State<SoundScreen> createState() => _SoundScreenState();
}

class _SoundScreenState extends State<SoundScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Personalizar sonido de alarma',
        showBackButton: true,
        showActions: false,
      ),
      body: Center(child: Text('Sonidos')),
    );
  }
}
