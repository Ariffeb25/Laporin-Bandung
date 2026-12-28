import 'package:flutter/material.dart';
import '../database_helper.dart';

class HomePage extends StatefulWidget {
  final Function(int) onPindahTab;

  const HomePage({super.key, required this.onPindahTab});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int totalLaporan = 0;
  int menunggu = 0;
  int diproses = 0;
  int selesai = 0;

  @override
  void initState() {
    super.initState();
    _muatRingkasan();
  }

  Future<void> _muatRingkasan() async {
    final data = await DatabaseHelper.bacaSemua();

    int hitungMenunggu = 0;
    int hitungDiproses = 0;
    int hitungSelesai = 0;

    for (final item in data) {
      final status = item['status']?.toString() ?? '';
      if (status == 'Menunggu') {
        hitungMenunggu++;
      } else if (status == 'Diproses') {
        hitungDiproses++;
      } else if (status == 'Selesai') {
        hitungSelesai++;
      }
    }

    if (!mounted) return;
    setState(() {
      totalLaporan = data.length;
      menunggu = hitungMenunggu;
      diproses = hitungDiproses;
      selesai = hitungSelesai;
    });
  }

  Widget _buatKartuRingkasan(String judul, int jumlah, Color warna, IconData ikon) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(ikon, color: warna, size: 32),
            const SizedBox(height: 8),
            Text(
              '$jumlah',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: warna,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              judul,
              style: const TextStyle(fontSize: 13, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Laporin Bandung'),
        actions: [
          IconButton(
            onPressed: _muatRingkasan,
            icon: const Icon(Icons.refresh),
            tooltip: 'Muat ulang data',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Ringkasan Laporan',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Pantau kondisi fasilitas umum di Kota Bandung secara lokal.',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buatKartuRingkasan(
                    'Total',
                    totalLaporan,
                    Colors.blue,
                    Icons.folder_copy,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buatKartuRingkasan(
                    'Menunggu',
                    menunggu,
                    Colors.orange,
                    Icons.hourglass_empty,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _buatKartuRingkasan(
                    'Diproses',
                    diproses,
                    Colors.purple,
                    Icons.build_circle_outlined,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buatKartuRingkasan(
                    'Selesai',
                    selesai,
                    Colors.green,
                    Icons.check_circle_outline,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => widget.onPindahTab(2),
              icon: const Icon(Icons.add),
              label: const Text('Tambah Laporan Baru'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1565C0),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: () => widget.onPindahTab(1),
              icon: const Icon(Icons.list_alt),
              label: const Text('Lihat Daftar Laporan'),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF1565C0),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
