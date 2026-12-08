import 'package:flutter/material.dart';

class EditMakanan extends StatefulWidget {
  const EditMakanan({super.key});

  @override
  State<EditMakanan> createState() => _EditMakananState();
}

class _EditMakananState extends State<EditMakanan> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Edit Makanan')),
    );
  }
}
