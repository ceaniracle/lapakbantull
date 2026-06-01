import 'package:flutter/material.dart';
import 'Page_lima.dart';

class PbbPage extends StatefulWidget {
  const PbbPage({super.key});

  @override
  State<PbbPage> createState() => _PbbPageState();
}

class _PbbPageState extends State<PbbPage> {
  final TextEditingController nopController = TextEditingController();

  @override
 Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        centerTitle: true,
        title: const Text(
          "PBB",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade400),
              ),
              child: TextField(
                controller: nopController,

                onSubmitted: (value) {
                  if (value.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("NOP tidak boleh kosong"),
                      ),
                    );
                  } else if (value == "764177342178410") {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const PbbPageDua(),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("NOP tidak ditemukan"),
                      ),
                    );
                  }
                },

                decoration: const InputDecoration(
                  icon: Icon(Icons.search),
                  hintText: "Masukan NOP...",
                  border: InputBorder.none,
                ),
              ),
            ),

            const SizedBox(height: 80),

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(
                    Icons.search_off,
                    size: 80,
                    color: Color(0xFF1E4D7B),
                  ),
                  SizedBox(height: 16),
                  Text(
                    "Masukan NOP untuk melihat\nrincian pajak.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}