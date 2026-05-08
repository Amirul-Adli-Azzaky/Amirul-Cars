import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // Controller dengan data sesuai instruksi
  final TextEditingController _nameController = TextEditingController(text: 'Amirul Adli Azzaky');
  final TextEditingController _nimController = TextEditingController(text: '241011700215');
  final TextEditingController _kelasController = TextEditingController(text: '04SIFE008');
  final TextEditingController _prodiController = TextEditingController(text: 'Sistem Informasi');
  
  String? _jenisKelamin = 'Laki-laki';

  bool _minatSUV = true;
  bool _minatSedan = false;
  bool _minatSport = true;

  void _tampilkanDialogSimpan() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Konfirmasi'),
          content: const Text('Apakah Anda yakin ingin menyimpan perubahan profil?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _tampilkanToast();
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  // Toast (Materi Pertemuan 4)
  void _tampilkanToast() {
    Fluttertoast.showToast(
        msg: "Profil Amirul Cars Berhasil Diperbarui!",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.green,
        textColor: Colors.white,
        fontSize: 16.0
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Pengguna', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Foto Profil (Sesuai langkah sebelumnya di folder assets)
          Center(
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.blueGrey, width: 3),
              ),
              child: const CircleAvatar(
                radius: 60,
                backgroundColor: Colors.grey,
                backgroundImage: AssetImage('assets/foto_profil.jpg'),
              ),
            ),
          ),
          const SizedBox(height: 25),
          
          // Field Biodata Lengkap
          _buildTextField(_nameController, 'Nama Lengkap', Icons.person_outline),
          const SizedBox(height: 15),
          _buildTextField(_nimController, 'NIM', Icons.badge_outlined),
          const SizedBox(height: 15),
          _buildTextField(_kelasController, 'Kelas', Icons.class_outlined),
          const SizedBox(height: 15),
          _buildTextField(_prodiController, 'Program Studi', Icons.account_tree_outlined),
          
          const SizedBox(height: 25),

          // Radio Button - Jenis Kelamin (Materi Pertemuan 7)
          const Text('Jenis Kelamin:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Row(
            children: [
              Expanded(
                child: RadioListTile<String>(
                  title: const Text('Laki-laki', style: TextStyle(fontSize: 14)),
                  value: 'Laki-laki',
                  groupValue: _jenisKelamin,
                  onChanged: (String? value) {
                    setState(() { _jenisKelamin = value; });
                  },
                ),
              ),
              Expanded(
                child: RadioListTile<String>(
                  title: const Text('Perempuan', style: TextStyle(fontSize: 14)),
                  value: 'Perempuan',
                  groupValue: _jenisKelamin,
                  onChanged: (String? value) {
                    setState(() { _jenisKelamin = value; });
                  },
                ),
              ),
            ],
          ),
          const Divider(),

          const Text('Kategori Favorit di Amirul Cars:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          CheckboxListTile(
            title: const Text('SUV'),
            value: _minatSUV,
            onChanged: (bool? value) {
              setState(() { _minatSUV = value!; });
            },
          ),
          CheckboxListTile(
            title: const Text('Sedan'),
            value: _minatSedan,
            onChanged: (bool? value) {
              setState(() { _minatSedan = value!; });
            },
          ),
          CheckboxListTile(
            title: const Text('Sport'),
            value: _minatSport,
            onChanged: (bool? value) {
              setState(() { _minatSport = value!; });
            },
          ),
          
          const SizedBox(height: 30),

          // Tombol Utama 
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueGrey[900],
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 5,
              ),
              onPressed: _tampilkanDialogSimpan,
              child: const Text(
                'SIMPAN PERUBAHAN', 
                style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold)
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // Helper widget untuk merapikan tampilan TextField
  Widget _buildTextField(TextEditingController controller, String label, IconData icon) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.blueGrey),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.blueGrey, width: 2),
        ),
      ),
    );
  }
}