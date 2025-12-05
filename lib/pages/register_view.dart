import 'package:flutter/material.dart';
import 'auth_storage.dart';
import 'login_view.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final depanCtrl = TextEditingController();
  final belakangCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  String? selectedHari;
  String? selectedBulan;
  String? selectedTahun;

  List<String> hari = List.generate(31, (i) => (i + 1).toString());
  List<String> bulan = [
    "Jan", "Feb", "Mar", "Apr", "Mei", "Jun",
    "Jul", "Agu", "Sep", "Okt", "Nov", "Des"
  ];
  List<String> tahun = List.generate(70, (i) => (1955 + i).toString());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Akun"),
        backgroundColor: const Color(0xFF7C8DB5),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //nama dpn
            const Text("Nama Depan"),
            const SizedBox(height: 6),
            TextField(
              controller: depanCtrl,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 18),

            //nama blkg
            const Text("Nama Belakang"),
            const SizedBox(height: 6),
            TextField(
              controller: belakangCtrl,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 18),

            //tgl
            const Text("Tanggal Lahir"),
            const SizedBox(height: 8),

            Row(
              children: [
                //hari
                Expanded(
                  child: DropdownButtonFormField(
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Hari",
                    ),
                    value: selectedHari,
                    items: hari.map((e) {
                      return DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() => selectedHari = value);
                    },
                  ),
                ),
                const SizedBox(width: 10),

                //bulan
                Expanded(
                  child: DropdownButtonFormField(
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Bulan",
                    ),
                    value: selectedBulan,
                    items: bulan.map((e) {
                      return DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() => selectedBulan = value);
                    },
                  ),
                ),
                const SizedBox(width: 10),

                //thn
                Expanded(
                  child: DropdownButtonFormField(
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Tahun",
                    ),
                    value: selectedTahun,
                    items: tahun.map((e) {
                      return DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() => selectedTahun = value);
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            //email
            const Text("Email"),
            const SizedBox(height: 6),
            TextField(
              controller: emailCtrl,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 18),

            //pw
            const Text("Password"),
            const SizedBox(height: 6),
            TextField(
              controller: passCtrl,
              obscureText: true,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 28),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3B5170),
                ),
                onPressed: () {
                  String email = emailCtrl.text.trim();
                  String pass = passCtrl.text.trim();

                  if (depanCtrl.text.isEmpty ||
                      belakangCtrl.text.isEmpty ||
                      selectedHari == null ||
                      selectedBulan == null ||
                      selectedTahun == null ||
                      email.isEmpty ||
                      pass.isEmpty) 
                  {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Semua field wajib diisi."),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }

                  if (AuthStorage.isEmailRegistered(email)) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Email sudah terdaftar."),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }

                  AuthStorage.register(email, pass);

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Berhasil mendaftar! Silakan login."),
                      backgroundColor: Colors.green,
                    ),
                  );

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginView()),
                  );
                },
                child: const Text("Daftar", style: TextStyle(fontSize: 16)),
              ),
            )
          ],
        ),
      ),
    );
  }
}
