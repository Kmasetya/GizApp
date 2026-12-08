import 'package:flutter/material.dart';
import 'package:mobile_skripsi/src/page/ai/history.dart';

class AiPage extends StatefulWidget {
  const AiPage({super.key});

  @override
  State<AiPage> createState() => _Ai();
}

//button
class PilihTopikButton extends StatefulWidget {
  final ValueChanged<String>? onSelected;

  const PilihTopikButton({super.key, this.onSelected});

  @override
  State<PilihTopikButton> createState() => _PilihTopikButtonState();
}

class _KotakFileOpsi extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;

  const _KotakFileOpsi({required this.child, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF0E88F2),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(width: 76, height: 76, child: Center(child: child)),
      ),
    );
  }
}

class _PilihTopikButtonState extends State<PilihTopikButton> {
  Future<void> _bukaPopupPilihan() async {
    final pilihan = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "File",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xFF231924),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _KotakFileOpsi(
                  onTap: () => Navigator.pop(context, 'Camera'),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.camera_alt, color: Colors.white, size: 30),
                      SizedBox(height: 4),
                      Text(
                        'Camera',
                        style: TextStyle(color: Colors.white, fontSize: 11),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                _KotakFileOpsi(
                  onTap: () => Navigator.pop(context, 'Image'),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.image, color: Colors.white, size: 30),
                      SizedBox(height: 4),
                      Text(
                        'Image',
                        style: TextStyle(color: Colors.white, fontSize: 11),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    if (pilihan != null) {
      widget.onSelected?.call(pilihan);
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: _bukaPopupPilihan,
      icon: const Icon(Icons.attach_file, size: 18),
      label: const Text('File'),
      style: TextButton.styleFrom(
        backgroundColor: const Color(0xFFDCF0FF),
        foregroundColor: const Color(0xFF231924),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
          side: const BorderSide(color: Color(0xFF0E88F2), width: 1.5),
        ),
      ),
    );
  }
} //---------------------------------------------------------

//history
class HistoryButton extends StatefulWidget {
  final ValueChanged<String>? onSelected;

  const HistoryButton({super.key, this.onSelected});

  @override
  State<HistoryButton> createState() => _HistoryButtonState();
}

class _HistoryButtonState extends State<HistoryButton> {
  Future<void> _bukaHistory() async {
    final pilihan = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "History",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xFF231924),
              ),
            ),
            const SizedBox(height: 16),
            // isi opsi history di sini
          ],
        ),
      ),
    );

    if (pilihan != null) {
      widget.onSelected?.call(pilihan);
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: _bukaHistory,
      label: const Text('History'),
      style: TextButton.styleFrom(
        backgroundColor: const Color(0xFFDCF0FF),
        foregroundColor: const Color(0xFF231924),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
          side: const BorderSide(color: Color(0xFF0E88F2), width: 1.5),
        ),
      ),
    );
  }
}

//----------------------------------------------------
class _Ai extends State<AiPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Ai")),
      body: SizedBox(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(height: 16),
              Center(
                child: Image.asset(
                  'image/logo.png',
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 12),
              Container(
                constraints: const BoxConstraints(minHeight: 130),
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFDCF0FF),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: const Color(0xFF0E88F2),
                    width: 1.5,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Tanyakan sesuatu tentang pola makan atau apa?",
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            PilihTopikButton(onSelected: (file) {}),
                            const SizedBox(width: 16),
                            HistoryButton(onSelected: (history) {}),
                          ],
                        ),
                        InkWell(
                          onTap: () {
                            // Aksi kirim prompt ke AI
                          },
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: const Color(0xFF0E88F2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.send_rounded,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
