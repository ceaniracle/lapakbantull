import 'package:flutter/material.dart';

class LastPage extends StatelessWidget {
  const LastPage({super.key});

  Widget buildItem(String title, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 5),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: valueColor ?? Colors.black,
            ),
          ),
          const Divider()
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail SPPT"),
        leading: const BackButton(), 
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              "No. NOP 378429749820294337",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 10),
            const Text(
              "AHMAD NABIL BAHROIN\nROGER SUMATRA",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Alamat Lengkap WP : Kab Bantul, Kec. Sewon, DS. Ngiring-iring, RT01/RW01",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),

            buildItem("Lokasi", "DS. Ngiring-iring, RT01/RW01"),

            // Status
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Status", style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 5),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "Sudah Lunas",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                const Divider()
              ],
            ),

            buildItem("Denda", "Rp. 0"),
            buildItem("NJOP Bumi", "Rp. 300,000"),
            buildItem("NJOP Bangunan", "Rp. 0"),
            buildItem("Luas Bumi", "227m"),
          ],
        ),
      ),
    );
  }
}