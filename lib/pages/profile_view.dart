import 'package:flutter/material.dart';
import '../data/dummy_data.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  // Data profil yang bisa diubah
  String name = "Mauludia Naila Rizza M.";
  String email = "rizzamaulaa@gmail.com";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),

      appBar: AppBar(
        backgroundColor: const Color(0xFF5F739C),
        elevation: 2,
        title: const Text(
          "Profil",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // FOTO + NAMA
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage("assets/rizza.jpg"),
            ),
            const SizedBox(height: 12),

            Text(
              name,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              email,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 30),

            // MENU PENGATURAN
            menuItem(Icons.edit, "Edit Profile", onTap: () {
              showEditProfileDialog(context);
            }),

            menuItem(Icons.settings, "Pengaturan"),
            menuItem(Icons.lock, "Privasi & Keamanan"),
            menuItem(Icons.help_outline, "Bantuan"),
            menuItem(Icons.info_outline, "Tentang Aplikasi"),
            menuItem(Icons.logout, "Logout", onTap: () {
              showLogoutDialog(context);
            }),

            const SizedBox(height: 30),

            // RIWAYAT PINJAM
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Riwayat Pinjam",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 15),

            SizedBox(
              height: 160,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: bookList.length,
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemBuilder: (context, index) {
                  final book = bookList[index];
                  return SizedBox(
                    width: 110,
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            book.posterPath,
                            width: 110,
                            height: 130,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          book.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // WIDGET MENU ITEM
  Widget menuItem(IconData icon, String title, {VoidCallback? onTap}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            blurRadius: 4,
            offset: const Offset(0, 2),
            color: Colors.black.withOpacity(0.1),
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.black87),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }

  // ❗ POPUP EDIT PROFILE
  void showEditProfileDialog(BuildContext context) {
    TextEditingController nameC = TextEditingController(text: name);
    TextEditingController emailC = TextEditingController(text: email);

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Edit Profile"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameC,
                decoration: const InputDecoration(labelText: "Nama"),
              ),
              TextField(
                controller: emailC,
                decoration: const InputDecoration(labelText: "Email"),
              ),
            ],
          ),
          actions: [
            TextButton(
              child: const Text("Batal"),
              onPressed: () => Navigator.pop(context),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5F739C),
              ),
              child: const Text("Simpan", style: TextStyle(color: Colors.white)),
              onPressed: () {
                setState(() {
                  name = nameC.text;
                  email = emailC.text;
                });
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  // ❗ POPUP LOGOUT
  void showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Logout"),
          content: const Text("Apakah kamu yakin ingin logout?"),
          actions: [
            TextButton(
              child: const Text("Batal"),
              onPressed: () => Navigator.pop(context),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: const Text("Logout", style: TextStyle(color: Colors.white)),
              onPressed: () {
                Navigator.pop(context);

                /// 👇 Arahkan ke halaman login (GANTI sesuai file login kamu)
                Navigator.pushReplacementNamed(context, "/login");
              },
            ),
          ],
        );
      },
    );
  }
}
