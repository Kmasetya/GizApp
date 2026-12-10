import 'package:flutter/material.dart';

class Senin extends StatefulWidget {
  const Senin({super.key});

  @override
  State<Senin> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<Senin> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(centerTitle: true, title: Text("Senin")));
  }
}
