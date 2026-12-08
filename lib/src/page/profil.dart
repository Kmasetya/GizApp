import 'package:flutter/material.dart';
import 'package:mobile_skripsi/src/page/profil_edit/edit_profil.dart';
import 'package:mobile_skripsi/src/page/profil_edit/edit_makanan.dart';

class profil extends StatefulWidget {
  const profil({super.key});

  @override
  State<profil> createState() => profilState();
}

class Card extends StatelessWidget {
  final String title;
  final String value;
  final String unit;
  final String? statusText;
  final Color statusBgColor;
  final Color statusBorderColor;
  final Color statusTextColor;

  const Card({
    super.key,
    required this.title,
    required this.value,
    required this.unit,
    this.statusText,
    this.statusBgColor = const Color(0xFFFFE5CC),
    this.statusBorderColor = const Color(0xFFD97706),
    this.statusTextColor = const Color(0xFFB45309),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: const Color(0xFFDCF0FF),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFF0E88F2), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF231924),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF231924),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    unit,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF231924),
                    ),
                  ),
                ],
              ),
              if (statusText != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: statusBgColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: statusBorderColor, width: 1.2),
                  ),
                  child: Text(
                    statusText!,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: statusTextColor,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class profilState extends State<profil> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Profil')),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
        child: Column(
          children: [
            const CircleAvatar(radius: 80, child: Icon(Icons.person, size: 80)),
            const SizedBox(height: 12),
            const Text(
              'NamaPengguna',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const Text(
              'alexarawles@gmail.com',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w300,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const EditProfil(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFDCF0FF),
                      foregroundColor: Colors.black,
                      side: const BorderSide(
                        color: Color(0xFF0E88F2), // Warna garis tepi (stroke)
                        width: 1.5,
                      ),
                    ),

                    label: const Text(
                      'Edit Profil',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const EditMakanan(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFDCF0FF),
                      foregroundColor: Colors.black,
                      side: const BorderSide(
                        color: Color(0xFF0E88F2), // Warna garis tepi (stroke)
                        width: 1.5,
                      ),
                    ),
                    label: const Text(
                      'Jadwal',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Card(
              title: 'Index Massa Tubuh (IMT)',
              value: '18',
              unit: 'kg/m2',
              statusText: 'Kurang',
            ),
            const SizedBox(height: 16),
            const Card(
              title: 'Berat Badan Ideal (BBI)',
              value: '63',
              unit: 'kg',
            ),
            const SizedBox(height: 16),
            const Card(
              title: 'Total Kebutuhan Energi (TTE)',
              value: '2.463',
              unit: 'kkal/hari',
            ),
          ],
        ),
      ),
    );
  }
}
