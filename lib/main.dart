import 'package:flutter/material.dart';
import 'package:ninja_id/levels_change.dart';

void main() {
  runApp( MaterialApp(
    home: const NinjaCard(),
  ));
}

class NinjaCard extends StatelessWidget {
  const NinjaCard({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: Text('Ninja Card'),
        centerTitle: true,
        elevation: 0.0,
        backgroundColor: Colors.grey[850],
        foregroundColor: Colors.white,

      ),

      body: const LevelChange(),

    );
  }
}



