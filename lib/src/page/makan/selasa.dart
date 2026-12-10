import 'package:flutter/material.dart';

class Selasa extends StatefulWidget {
  const Selasa({super.key});

  @override
  State<Selasa> createState() => _SelasaState();
}

class _SelasaState extends State<Selasa> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Selasa"), centerTitle: true));
  }
}
