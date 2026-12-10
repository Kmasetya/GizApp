import 'package:flutter/material.dart';
import 'package:mobile_skripsi/src/page/makan/senin.dart';
import 'package:mobile_skripsi/src/page/makan/selasa.dart';
// import 'package:mobile_skripsi/src/page/makan/rabu.dart';
// import 'package:mobile_skripsi/src/page/makan/kamis.dart';
// import 'package:mobile_skripsi/src/page/makan/jumat.dart';
// import 'package:mobile_skripsi/src/page/makan/sabtu.dart';
// import 'package:mobile_skripsi/src/page/makan/minggu.dart';

class Makan extends StatefulWidget {
  const Makan({super.key});

  @override
  State<Makan> createState() => _MakanState();
}

////------------------------button
class TombolMakan extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  final ValueChanged<String>? onSelected;

  const TombolMakan({
    super.key,
    required this.child,
    required this.onTap,
    this.onSelected,
  });

  @override
  State<TombolMakan> createState() => _TombolMakanState();
}

class _TombolMakanState extends State<TombolMakan> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        widget.onTap();
        widget.onSelected?.call('makan');
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF0E88F2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: DefaultTextStyle(
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
          child: widget.child,
        ),
      ),
    );
  }
}

//-------------------------------------------------
class _MakanState extends State<Makan> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Rekomendasi Makanan")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TombolMakan(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Senin()),
                );
                // Aksi saat tombol ditekan
              },
              onSelected: (Senin) {
                // Callback opsional saat terpilih
              },
              child: const Row(children: [Text('Senin')]),
            ),
            SizedBox(height: 12),
            TombolMakan(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Selasa()),
                );
                //aksi
              },
              onSelected: (nilai2) {
                //callback
              },
              child: const Row(children: [Text('Selasa')]),
            ),
            SizedBox(height: 12),
            TombolMakan(
              child: const Row(children: [Text("Rabu")]),
              onTap: () {
                //tombol
              },
              onSelected: (nilai3) {
                //callback
              },
            ),
            SizedBox(height: 12),
            TombolMakan(
              child: const Row(children: [Text("Kamis")]),
              onTap: () {
                //tombol
              },
              onSelected: (nilai4) {
                //callback
              },
            ),
            SizedBox(height: 12),
            TombolMakan(
              child: const Row(children: [Text("Kamis")]),
              onTap: () {
                //tombol
              },
              onSelected: (nilai5) {
                //callback
              },
            ),
            SizedBox(height: 12),
            TombolMakan(
              child: const Row(children: [Text("Sabtu")]),
              onTap: () {
                //tombol
              },
              onSelected: (nilai6) {
                //callback
              },
            ),
            SizedBox(height: 12),
            TombolMakan(
              child: const Row(children: [Text("Minggu")]),
              onTap: () {
                //tombol
              },
              onSelected: (nilai7) {
                //callback
              },
            ),
          ],
        ),
      ),
    );
  }
}
