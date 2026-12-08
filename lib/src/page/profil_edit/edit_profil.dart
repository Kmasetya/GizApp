import 'package:flutter/material.dart';

class EditProfil extends StatefulWidget {
  const EditProfil({super.key});

  @override
  State<EditProfil> createState() => _EditProfil();
}

class EditCard1 extends StatelessWidget {
  final String title;
  final String value;

  const EditCard1({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFDCF0FF),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF0E88F2), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: Color(0xFF231924),
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF231924),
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

class EditCard2 extends StatelessWidget {
  final String title;
  final String value;
  final IconData? statusIcon;

  const EditCard2({
    super.key,
    required this.title,
    required this.value,
    this.statusIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFDCF0FF),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF0E88F2), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: Color(0xFF231924),
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF231924),
                  ),
                ),
              ),
              if (statusIcon != null) ...[
                const SizedBox(width: 4),
                Icon(statusIcon!, size: 18, color: const Color(0xFF231924)),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _EditProfil extends State<EditProfil> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Edit Profil')),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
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
            SizedBox(height: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const EditCard1(title: 'Full name', value: 'Alexa Rawles'),
                const SizedBox(height: 12),
                const EditCard1(title: 'Email', value: 'alexarawles@gmail.com'),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: const [
                Expanded(
                  child: EditCard2(
                    title: "Jenis Kelamin",
                    value: "Perempuan",
                    statusIcon: Icons.arrow_drop_down,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: EditCard2(title: "Usia", value: "40"),
                ),
              ],
            ),
            SizedBox(height: 12),
            Column(
              children: [
                Row(
                  children: const [
                    Expanded(
                      child: EditCard2(title: "Tinggi Badan", value: "160"),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: EditCard2(title: "Berat Badan", value: "40"),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 12),
            Column(
              children: [
                Row(
                  children: const [
                    Expanded(
                      child: EditCard2(
                        title: "Tinggi Badan",
                        value: "160",
                        statusIcon: Icons.arrow_drop_down,
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: EditCard2(
                        title: "Berat Badan",
                        value: "40",
                        statusIcon: Icons.arrow_drop_down,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const EditCard1(title: 'Alergi Makanan', value: 'Ayam Goreng'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
