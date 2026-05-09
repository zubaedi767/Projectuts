import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // Data profil mahasiswa
   String _nama = "Muhamad Zubaedi";
  String _nim = "241011701301";
  String _kelas = "V.925";
  String _email = "Muhamadzubaedi371@gmail.com";
  String _telepon = "0812-3456-7890";
  String _prodi = "Sistem Informasi";
  String _fakultas = "Fakultas Ilmu Komputer";
  String _universitas = "Universitas Pamulang";
  String _angkatan = "2024";
  String _ipk = "3.85";
  String _semester = "Semester 4";
  String _dosenWali = "Nafiah, M.Kom";
  String _status = "Aktif";
  // Untuk foto profil
  String? _photoUrl;
  File? _imageFile;
  final ImagePicker _picker = ImagePicker();
  final TextEditingController _urlController = TextEditingController();
  
  // Prestasi mahasiswa
  List<Map<String, dynamic>> _prestasi = [
    {
      'title': 'Juara 1 Mobile Programming Competition',
      'year': '2024',
      'icon': Icons.emoji_events,
    },
    {
      'title': 'Best Paper Seminar Nasional',
      'year': '2023',
      'icon': Icons.description,
    },
    {
      'title': 'Mahasiswa Berprestasi Fakultas',
      'year': '2024',
      'icon': Icons.star,
    },
  ];
  
  // Mata kuliah yang diambil
  List<Map<String, dynamic>> _mataKuliah = [
    {'name': 'Mobile Programming', 'sks': 4, 'nilai': 'A'},
    {'name': 'Basis Data Lanjut', 'sks': 3, 'nilai': 'A-'},
    {'name': 'Rekayasa Perangkat Lunak', 'sks': 3, 'nilai': 'B+'},
    {'name': 'UI/UX Design', 'sks': 3, 'nilai': 'A'},
    {'name': 'Jaringan Komputer', 'sks': 3, 'nilai': 'B+'},
  ];
  
  // Fungsi untuk memilih gambar dari galeri
  Future<void> _pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );
      
      if (image != null) {
        setState(() {
          _imageFile = File(image.path);
          _photoUrl = null;
          _urlController.clear();
        });
        
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Foto profil berhasil diubah dari galeri!"),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Gagal memilih gambar: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
  
  // Fungsi untuk mengambil foto dari kamera
  Future<void> _takePhotoFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
      );
      
      if (image != null) {
        setState(() {
          _imageFile = File(image.path);
          _photoUrl = null;
          _urlController.clear();
        });
        
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Foto profil berhasil diambil dari kamera!"),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Gagal mengambil foto: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
  
  // Fungsi untuk mengambil foto dari URL
  void _setImageFromUrl() {
    String url = _urlController.text.trim();
    if (url.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Masukkan URL gambar terlebih dahulu!"),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }
    
    // Validasi URL sederhana
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("URL harus dimulai dengan http:// atau https://"),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }
    
    setState(() {
      _photoUrl = url;
      _imageFile = null;
    });
    
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Foto profil berhasil diubah dari URL!"),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
  
  // Dialog untuk input URL
  void _showUrlInputDialog() {
    _urlController.clear();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Row(
          children: [
            Icon(Icons.link, color: Colors.indigo),
            SizedBox(width: 10),
            Text("Masukkan URL Gambar"),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Masukkan URL gambar profil Anda",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _urlController,
              decoration: InputDecoration(
                hintText: "https://example.com/foto.jpg",
                prefixIcon: const Icon(Icons.link),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              keyboardType: TextInputType.url,
            ),
            const SizedBox(height: 8),
            const Text(
              "Contoh URL: https://i.pravatar.cc/150",
              style: TextStyle(fontSize: 10, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: _setImageFromUrl,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text("Gunakan URL"),
          ),
        ],
      ),
    );
  }
  
  // Dialog pilihan ganti foto
  void _showChangePhotoDialog() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Ganti Foto Profil",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            // Opsi dari Galeri
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.photo_library, color: Colors.blue),
              ),
              title: const Text("Pilih dari Galeri"),
              subtitle: const Text("Ambil foto dari galeri HP"),
              onTap: () {
                Navigator.pop(context);
                _pickImageFromGallery();
              },
            ),
            // Opsi dari Kamera
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.camera_alt, color: Colors.green),
              ),
              title: const Text("Ambil Foto"),
              subtitle: const Text("Ambil foto langsung dari kamera"),
              onTap: () {
                Navigator.pop(context);
                _takePhotoFromCamera();
              },
            ),
            // Opsi dari URL
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.purple.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.link, color: Colors.purple),
              ),
              title: const Text("Dari URL"),
              subtitle: const Text("Masukkan link gambar online"),
              onTap: () {
                Navigator.pop(context);
                _showUrlInputDialog();
              },
            ),
            // Opsi Hapus Foto
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.red.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.delete, color: Colors.red),
              ),
              title: const Text("Hapus Foto"),
              subtitle: const Text("Kembali ke foto default"),
              onTap: () {
                setState(() {
                  _imageFile = null;
                  _photoUrl = null;
                  _urlController.clear();
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Foto profil telah dihapus"),
                    backgroundColor: Colors.orange,
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
  
  void _showEditDialog() {
    final TextEditingController namaController = TextEditingController(text: _nama);
    final TextEditingController nimController = TextEditingController(text: _nim);
    final TextEditingController kelasController = TextEditingController(text: _kelas);
    final TextEditingController emailController = TextEditingController(text: _email);
    final TextEditingController teleponController = TextEditingController(text: _telepon);
    final TextEditingController prodiController = TextEditingController(text: _prodi);
    final TextEditingController fakultasController = TextEditingController(text: _fakultas);
    final TextEditingController universitasController = TextEditingController(text: _universitas);
    final TextEditingController angkatanController = TextEditingController(text: _angkatan);
    final TextEditingController ipkController = TextEditingController(text: _ipk);
    final TextEditingController semesterController = TextEditingController(text: _semester);
    final TextEditingController dosenWaliController = TextEditingController(text: _dosenWali);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.edit, color: Colors.indigo),
            SizedBox(width: 10),
            Text("Edit Data Mahasiswa"),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildEditField(controller: namaController, label: "Nama Lengkap", icon: Icons.person),
              _buildEditField(controller: nimController, label: "NIM", icon: Icons.numbers),
              _buildEditField(controller: kelasController, label: "Kelas", icon: Icons.class_),
              _buildEditField(controller: emailController, label: "Email", icon: Icons.email, keyboardType: TextInputType.emailAddress),
              _buildEditField(controller: teleponController, label: "No. Telepon", icon: Icons.phone, keyboardType: TextInputType.phone),
              _buildEditField(controller: prodiController, label: "Program Studi", icon: Icons.school),
              _buildEditField(controller: fakultasController, label: "Fakultas", icon: Icons.business),
              _buildEditField(controller: universitasController, label: "Universitas", icon: Icons.account_balance),
              _buildEditField(controller: angkatanController, label: "Angkatan", icon: Icons.calendar_today),
              _buildEditField(controller: ipkController, label: "IPK", icon: Icons.grade, keyboardType: TextInputType.number),
              _buildEditField(controller: semesterController, label: "Semester", icon: Icons.menu_book),
              _buildEditField(controller: dosenWaliController, label: "Dosen Wali", icon: Icons.person_outline),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Batal")),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _nama = namaController.text;
                _nim = nimController.text;
                _kelas = kelasController.text;
                _email = emailController.text;
                _telepon = teleponController.text;
                _prodi = prodiController.text;
                _fakultas = fakultasController.text;
                _universitas = universitasController.text;
                _angkatan = angkatanController.text;
                _ipk = ipkController.text;
                _semester = semesterController.text;
                _dosenWali = dosenWaliController.text;
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Data mahasiswa berhasil diupdate!"), backgroundColor: Colors.green),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
            child: const Text("Simpan"),
          ),
        ],
      ),
    );
  }
  
  Widget _buildEditField({required TextEditingController controller, required String label, required IconData icon, TextInputType? keyboardType}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, size: 20, color: Colors.indigo),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          "Profil Mahasiswa",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.indigo,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: _showEditDialog,
            icon: const Icon(Icons.edit),
            tooltip: "Edit Profil",
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header dengan identitas mahasiswa
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.indigo, Color(0xFF6366F1), Color(0xFF8B5CF6)],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  // Avatar dengan tombol ganti
                  Stack(
                    children: [
                      GestureDetector(
                        onTap: _showChangePhotoDialog,
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 4),
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 15)],
                          ),
                          child: CircleAvatar(
                            radius: 65,
                            backgroundColor: Colors.white,
                            child: CircleAvatar(
                              radius: 60,
                              backgroundImage: _getImageProvider(),
                              onBackgroundImageError: (_, __) {
                                setState(() {
                                  _photoUrl = null;
                                  _imageFile = null;
                                });
                              },
                            ),
                          ),
                        ),
                      ),
                      // Icon camera untuk ganti foto
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: _showChangePhotoDialog,
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 5,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.camera_alt,
                              size: 22,
                              color: Colors.indigo,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _nama,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.verified, size: 14, color: Colors.white),
                        const SizedBox(width: 4),
                        Text(_status, style: const TextStyle(color: Colors.white, fontSize: 12)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _nim,
                      style: const TextStyle(fontSize: 14, color: Colors.white, fontWeight: FontWeight.w500),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Kartu Informasi Akademik
                  _buildSectionCard(
                    title: "Informasi Akademik",
                    icon: Icons.school,
                    color: Colors.indigo,
                    children: [
                      _buildInfoRow(Icons.assignment_ind, "Program Studi", _prodi),
                      _buildInfoRow(Icons.business, "Fakultas", _fakultas),
                      _buildInfoRow(Icons.account_balance, "Universitas", _universitas),
                      _buildInfoRow(Icons.calendar_today, "Angkatan", _angkatan),
                      _buildInfoRow(Icons.menu_book, "Semester", _semester),
                      _buildInfoRow(Icons.person_outline, "Dosen Wali", _dosenWali),
                    ],
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Kartu Prestasi dan IPK
                  Row(
                    children: [
                      Expanded(
                        child: _buildStatCard(
                          title: "IPK",
                          value: _ipk,
                          icon: Icons.grade,
                          color: Colors.amber,
                          subtitle: "Cumlaude",
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildStatCard(
                          title: "Mata Kuliah",
                          value: "${_mataKuliah.length}",
                          icon: Icons.book,
                          color: Colors.green,
                          subtitle: "SKS: ${_mataKuliah.fold(0, (sum, item) => sum + (item['sks'] as int))}",
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Kartu Mata Kuliah
                  _buildSectionCard(
                    title: "Mata Kuliah Semester Ini",
                    icon: Icons.menu_book,
                    color: Colors.green,
                    children: [
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _mataKuliah.length,
                        separatorBuilder: (context, index) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final mk = _mataKuliah[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: _getNilaiColor(mk['nilai']).withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Center(
                                    child: Text(
                                      mk['nilai'],
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: _getNilaiColor(mk['nilai']),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        mk['name'],
                                        style: const TextStyle(fontWeight: FontWeight.w500),
                                      ),
                                      Text(
                                        "${mk['sks']} SKS",
                                        style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                                      ),
                                    ],
                                  ),
                                ),
                                Text(
                                  _getNilaiText(mk['nilai']),
                                  style: TextStyle(fontSize: 12, color: _getNilaiColor(mk['nilai'])),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Kartu Prestasi
                  if (_prestasi.isNotEmpty)
                    _buildSectionCard(
                      title: "Prestasi & Penghargaan",
                      icon: Icons.emoji_events,
                      color: Colors.amber,
                      children: _prestasi.map((prestasi) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.amber.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(prestasi['icon'], color: Colors.amber, size: 24),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(prestasi['title'], style: const TextStyle(fontWeight: FontWeight.w500)),
                                    Text(prestasi['year'], style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  
                  const SizedBox(height: 16),
                  
                  // Kartu Kontak
                  _buildSectionCard(
                    title: "Kontak",
                    icon: Icons.contact_phone,
                    color: Colors.red,
                    children: [
                      _buildInfoRow(Icons.email, "Email", _email),
                      _buildInfoRow(Icons.phone, "No. Telepon", _telepon),
                      _buildInfoRow(Icons.message, "WhatsApp", _telepon),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Tombol Edit
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: _showEditDialog,
                      icon: const Icon(Icons.edit),
                      label: const Text("Edit Data Mahasiswa"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  // Fungsi untuk mendapatkan ImageProvider
  ImageProvider _getImageProvider() {
    if (_imageFile != null) {
      return FileImage(_imageFile!);
    } else if (_photoUrl != null && _photoUrl!.isNotEmpty) {
      return NetworkImage(_photoUrl!);
    } else {
      // Default avatar menggunakan AssetImage atau NetworkImage
      return const NetworkImage('https://ui-avatars.com/api/?background=4F46E5&color=fff&size=120&name=User&length=1&bold=true');
    }
  }
  
  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Color color,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 22),
                ),
                const SizedBox(width: 12),
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }
  
  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey.shade600),
          const SizedBox(width: 12),
          SizedBox(
            width: 100,
            child: Text(label, style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10)],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: color),
          ),
          const SizedBox(height: 4),
          Text(title, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
          const SizedBox(height: 2),
          Text(subtitle, style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
        ],
      ),
    );
  }
  
  Color _getNilaiColor(String nilai) {
    switch (nilai) {
      case 'A':
        return Colors.green;
      case 'A-':
        return Colors.lightGreen;
      case 'B+':
        return Colors.blue;
      case 'B':
        return Colors.cyan;
      default:
        return Colors.orange;
    }
  }
  
  String _getNilaiText(String nilai) {
    switch (nilai) {
      case 'A':
        return 'Sangat Baik';
      case 'A-':
        return 'Baik Sekali';
      case 'B+':
        return 'Baik';
      default:
        return 'Cukup';
    }
  }
}