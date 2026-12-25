// Mengimpor antarmuka Flutter dan SharedPreferences
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Mengimpor database helper dan halaman kelola karyawan & pelanggan
import '../helpers/database_helper.dart';
import 'kelola_karyawan_page.dart';
import 'kelola_pelanggan_page.dart';

// Halaman Pengaturan Profil Toko, Instagram, & Footer Struk Kasir
class ProfilTokoPage extends StatefulWidget {
  const ProfilTokoPage({super.key});

  @override
  State<ProfilTokoPage> createState() => _ProfilTokoPageState();
}

class _ProfilTokoPageState extends State<ProfilTokoPage> {
  // Controller formulir pengaturan identitas toko
  final _namaTokoController = TextEditingController();
  final _alamatController = TextEditingController();
  final _noWaController = TextEditingController();
  final _igTokoController = TextEditingController();
  final _footerController = TextEditingController();

  // Status visual tombol simpan
  bool _sedangMenyimpan = false;

  // Nama kasir aktif yang sedang bertugas
  String _activeCashierName = 'Belum Ditentukan';

  // Tantangan 3 (T3 M13): Total member pelanggan terdaftar di SQLite
  int _totalPelanggan = 0;

  @override
  void initState() {
    super.initState();
    _muatProfilToko();
  }

  @override
  void dispose() {
    _namaTokoController.dispose();
    _alamatController.dispose();
    _noWaController.dispose();
    _igTokoController.dispose();
    _footerController.dispose();
    super.dispose();
  }

  // --- MEMBACA PENGATURAN TOKO DARI SHAREDPREFERENCES & JUMLAH PELANGGAN SQLITE ---
  Future<void> _muatProfilToko() async {
    final prefs = await SharedPreferences.getInstance();
    final totalPelanggan = await DatabaseHelper.instance.countPelanggan();
    if (!mounted) return;
    setState(() {
      _namaTokoController.text =
          prefs.getString('nama_toko') ?? 'SmartKasir Poliban';
      _alamatController.text = prefs.getString('alamat_toko') ??
          'Jl. Brigjend H. Hasan Basry, Banjarmasin';
      _noWaController.text = prefs.getString('no_wa') ?? '081234567890';
      // Tantangan 3 (Bagian J): baca akun Instagram toko
      _igTokoController.text =
          prefs.getString('ig_toko') ?? '@smartkasir.poliban';
      _footerController.text = prefs.getString('footer_struk') ??
          'Terima Kasih Atas Kunjungan Anda! Barang yang sudah dibeli tidak dapat ditukar.';
      _activeCashierName =
          prefs.getString('active_cashier_name') ?? 'Belum Ditentukan';
      _totalPelanggan = totalPelanggan;
    });
  }

  // --- MENYIMPAN PENGATURAN TOKO KE SHAREDPREFERENCES ---
  Future<void> _simpanProfilToko() async {
    setState(() => _sedangMenyimpan = true);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('nama_toko', _namaTokoController.text.trim());
    await prefs.setString('alamat_toko', _alamatController.text.trim());
    await prefs.setString('no_wa', _noWaController.text.trim());
    // Tantangan 3 (Bagian J): simpan akun Instagram toko dengan key 'ig_toko'
    await prefs.setString('ig_toko', _igTokoController.text.trim());
    await prefs.setString('footer_struk', _footerController.text.trim());

    if (!mounted) return;
    setState(() => _sedangMenyimpan = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Identitas toko berhasil diperbarui!'),
        backgroundColor: Colors.green.shade700,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          'Profil & Pengaturan Toko',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // KARTU RINGKASAN KASIR BERTUGAS
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE2E8F0)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: primaryColor,
                    child: const Icon(
                      Icons.storefront,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'KASIR AKTIF SHIFT INI',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          _activeCashierName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const KelolaKaryawanPage(),
                        ),
                      );
                      _muatProfilToko();
                    },
                    icon: const Icon(Icons.people_outline, size: 16),
                    label: const Text('Kelola'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // MENU MANAJEMEN DATA PELANGGAN & MEMBER (MODUL M13 + TANTANGAN T3)
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE2E8F0)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ListTile(
                leading: const CircleAvatar(
                  radius: 20,
                  backgroundColor: Color(0xFF0D9488),
                  child: Icon(Icons.people_alt, color: Colors.white, size: 20),
                ),
                title: const Text(
                  'Data Pelanggan & Lokasi GPS',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                subtitle: Text(
                  '$_totalPelanggan Member Pelanggan Terdaftar',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                trailing: Icon(Icons.chevron_right, color: primaryColor),
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const KelolaPelangganPage(),
                    ),
                  );
                  _muatProfilToko();
                },
              ),
            ),
            const SizedBox(height: 20),

            // FORM IDENTITAS USAHA (SHAREDPREFERENCES)
            Text(
              'IDENTITAS USAHA & STRUK KASIR',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
                color: primaryColor,
              ),
            ),
            const SizedBox(height: 12),

            // 1. NAMA TOKO
            TextFormField(
              controller: _namaTokoController,
              decoration: InputDecoration(
                labelText: 'Nama Toko / Usaha',
                prefixIcon: const Icon(Icons.store),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 14),

            // 2. ALAMAT TOKO
            TextFormField(
              controller: _alamatController,
              maxLines: 2,
              decoration: InputDecoration(
                labelText: 'Alamat Toko',
                prefixIcon: const Icon(Icons.location_on_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 14),

            // 3. KONTAK WHATSAPP / TELEPON
            TextFormField(
              controller: _noWaController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: 'Nomor WhatsApp / Kontak Toko',
                prefixIcon: const Icon(Icons.phone_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 14),

            // 4. AKUN INSTAGRAM TOKO (Tantangan 3 Bagian J)
            TextFormField(
              controller: _igTokoController,
              decoration: InputDecoration(
                labelText: 'Akun Instagram Toko',
                hintText: 'Contoh: @nama_toko',
                prefixIcon: const Icon(Icons.alternate_email),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 14),

            // 5. CATATAN KAKI STRUK (FOOTER RECEIPT)
            TextFormField(
              controller: _footerController,
              maxLines: 2,
              decoration: InputDecoration(
                labelText: 'Catatan Kaki Struk (Footer Nota)',
                hintText: 'Contoh: Terima kasih atas kunjungan Anda!',
                prefixIcon: const Icon(Icons.receipt_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 24),

            // TOMBOL SIMPAN PENGATURAN
            ElevatedButton.icon(
              onPressed: _sedangMenyimpan ? null : _simpanProfilToko,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              icon: _sedangMenyimpan
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Icon(Icons.save),
              label: Text(
                _sedangMenyimpan
                    ? 'Menyimpan Pengaturan...'
                    : 'Simpan Profil Toko',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
