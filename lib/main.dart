import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Praktikum Flutter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          elevation: 2.0,
          centerTitle: true,
        ),
        // Tambahkan 'const' dan gunakan desimal '.0'
        // GANTI CardTheme MENJADI CardThemeData
        cardTheme: const CardThemeData(
          elevation: 2.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10.0)),
          ),
        ),
      ),
      home: const MenuPage(),
    ); // <-- Ini titik koma penutupnya MaterialApp
  }
}

// ================= MENU UTAMA =================
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Praktikum Flutter",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        children: [
          item(context, "8.1 TextField", Icons.text_fields, const Ex81()),
          item(context, "8.2 Submit", Icons.send, const Ex82()),
          item(context, "8.3 Decoration", Icons.border_color, const Ex83()),
          item(context, "8.4 Checkbox", Icons.check_box, const Ex84()),
          item(context, "8.5 Multiple Checkbox", Icons.checklist, const Ex85()),
          item(context, "8.7 Output Checkbox", Icons.fact_check, const Ex87()),
          item(context, "8.8 CheckboxListTile", Icons.list_alt, const Ex88()),
          item(context, "8.9 Radio", Icons.radio_button_checked, const Ex89()),

          // ================= YANG SEBELUMNYA MERAH =================
          item(
            context,
            "8.10 Radio State",
            Icons.radio_button_checked,
            const Ex810(),
          ),
          item(
            context,
            "8.11 Radio UI",
            Icons.radio_button_checked,
            const Ex811(),
          ),

          // =========================================================
          item(context, "8.12 Switch", Icons.toggle_on, const Ex812()),

          // ================= YANG SEBELUMNYA MERAH =================
          item(context, "8.13 Switch Console", Icons.terminal, const Ex813()),
          item(context, "8.14 SwitchListTile", Icons.toggle_on, const Ex814()),

          // =========================================================
          item(context, "8.15 Slider", Icons.linear_scale, const Ex815()),
          item(context, "8.16 DatePicker", Icons.date_range, const Ex816()),
          item(context, "8.17 TimePicker", Icons.access_time, const Ex817()),
          item(context, "8.18 Button", Icons.smart_button, const Ex818()),

          // ================= YANG SEBELUMNYA MERAH =================
          item(context, "8.19 IconButton", Icons.touch_app, const Ex819()),
          item(context, "8.20 FAB", Icons.add_circle, const Ex820()),
          item(context, "8.21 FAB Extended", Icons.add_box, const Ex821()),
          item(
            context,
            "8.22 Dropdown",
            Icons.arrow_drop_down_circle,
            const Ex822(),
          ),
          item(
            context,
            "8.23 Container",
            Icons.check_box_outline_blank,
            const Ex823(),
          ),
          item(context, "8.24 Width Height", Icons.aspect_ratio, const Ex824()),
          item(context, "8.25 Padding", Icons.padding, const Ex825()),
          item(context, "8.26 Margin", Icons.margin, const Ex826()),

          // =========================================================
          item(context, "8.27 ListView", Icons.view_list, const Ex827()),
          item(context, "8.30 GridView", Icons.grid_view, const Ex830()),
          item(context, "8.31 Card", Icons.credit_card, const Ex831()),
          item(context, "8.33 Expanded", Icons.open_in_full, const Ex833()),
          item(context, "8.34 Flex", Icons.line_weight, const Ex834()),
          item(
            context,
            "8.35 Expanded vs Flexible",
            Icons.compare_arrows,
            const Ex835(),
          ),
          item(
            context,
            "8.36 Portrait",
            Icons.screen_lock_portrait,
            const Ex836(),
          ),
          item(
            context,
            "8.37 Landscape",
            Icons.screen_lock_landscape,
            const Ex837(),
          ),
          item(context, "8.38 MQ vs LB", Icons.devices, const Ex838()),
          item(context, "8.39 Layout Full", Icons.fullscreen, const Ex839()),
          item(context, "8.40 Layout Half", Icons.view_sidebar, const Ex840()),
          item(context, "8.41 Layout Small", Icons.view_compact, const Ex841()),
          item(context, "8.42 AlertDialog", Icons.warning, const Ex842()),
          item(context, "8.43 SimpleDialog", Icons.list, const Ex843()),
          item(context, "8.47 Custom Font", Icons.font_download, const Ex847()),
          item(context, "8.48 Theme Font", Icons.text_format, const Ex848()),

          // ================= YANG SEBELUMNYA MERAH =================
          item(context, "8.49 Controller + Time", Icons.timer, const Ex849()),
          item(
            context,
            "8.50 Button + Dropdown",
            Icons.build_circle,
            const Ex850(),
          ),
          item(context, "8.52 Grid + Dialog", Icons.grid_on, const Ex852()),
          item(
            context,
            "8.53 Font + Expanded",
            Icons.text_increase,
            const Ex853(),
          ),
          item(
            context,
            "8.54 Flexible + MQ",
            Icons.phonelink_setup,
            const Ex854(),
          ),

          // =========================================================
          item(context, "8.55 MQ + LB", Icons.important_devices, const Ex855()),

          // ================= YANG SEBELUMNYA MERAH =================
          item(
            context,
            "8.56 Layout Dinamis",
            Icons.auto_awesome_mosaic,
            const Ex856(),
          ),

          // =========================================================
          const Divider(thickness: 2, height: 30),

          // Evaluasi
          item(
            context,
            "Evaluasi (Visi & Misi)",
            Icons.school,
            const ExEvaluasi(),
            isHighlight: true,
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // Desain Menu List Tile agar terlihat seperti App beneran
  Widget item(
    BuildContext c,
    String t,
    IconData icon,
    Widget p, {
    bool isHighlight = false,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      color: isHighlight ? Colors.blue.shade50 : Colors.white,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isHighlight ? Colors.blue : Colors.blue.shade100,
          child: Icon(
            icon,
            color: isHighlight ? Colors.white : Colors.blue.shade800,
          ),
        ),
        title: Text(
          t,
          style: TextStyle(
            fontWeight: isHighlight ? FontWeight.bold : FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
        onTap: () {
          Navigator.push(c, MaterialPageRoute(builder: (_) => p));
        },
      ),
    );
  }
}

// ===========================================================
// ================= BAB 8 - ISI PRAKTIKUM ===================
// ===========================================================

// ================= 8.1 =================
class Ex81 extends StatelessWidget {
  const Ex81({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.1 TextField")),
      body: const Padding(padding: EdgeInsets.all(16.0), child: TextField()),
    );
  }
}

// ================= 8.2 =================
class Ex82 extends StatefulWidget {
  const Ex82({super.key});

  @override
  State<Ex82> createState() => _Ex82State();
}

class _Ex82State extends State<Ex82> {
  final TextEditingController c = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.2 Submit")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: c),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) =>
                      AlertDialog(content: Text("Hallo apa kabar: ${c.text}")),
                );
              },
              child: const Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}


// ================= 8.3 Decoration =================
class Ex83 extends StatefulWidget {
  const Ex83({super.key});

  @override
  State<Ex83> createState() => _Ex83State();
}

class _Ex83State extends State<Ex83> {
  final TextEditingController _controller = TextEditingController();
  String _hasilNama = ""; // Variabel untuk menyimpan teks yang diinput

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Percobaan Menggunakan Widget"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                // Ikon di LUAR kotak (sebelah kiri)
                icon: Icon(Icons.account_circle, color: Colors.blue),
                // Ikon di DALAM kotak (sebelah kiri)
                prefixIcon: Icon(Icons.person, color: Colors.blue),
                labelText: "Nama Anda",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Memperbarui UI saat tombol ditekan
                setState(() {
                  _hasilNama = _controller.text;
                });
              },
              child: const Text("Submit"),
            ),
            const SizedBox(height: 20),
            // Teks yang muncul di bawah tombol
            Text(
              _hasilNama,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= 8.4 =================
class Ex84 extends StatefulWidget {
  const Ex84({super.key});

  @override
  State<Ex84> createState() => _Ex84State();
}

class _Ex84State extends State<Ex84> {
  bool val = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("8.4 Checkbox"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Agar teks rata kiri
          children: [
            const Text(
              "Bahasa pemrograman yang dikuasai:",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10), // Memberi jarak antara teks dan checkbox
            CheckboxListTile(
              value: val,
              title: const Text("Python"),

              // controlAffinity: ListTileControlAffinity.leading,
              onChanged: (v) {
                setState(() {
                  val = v!;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ================= 8.5 =================
class Ex85 extends StatefulWidget {
  const Ex85({super.key});

  @override
  State<Ex85> createState() => _Ex85State();
}

class _Ex85State extends State<Ex85> {
  // 4 variabel state untuk masing-masing bahasa
  bool python = false;
  bool java = false;
  bool php = false;
  bool js = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("8.5 Multiple Checkbox"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Bahasa pemrograman yang dikuasai:",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            CheckboxListTile(
              value: python,
              title: const Text("Python"),
              onChanged: (v) {
                setState(() {
                  python = v!;
                });
              },
            ),
            CheckboxListTile(
              value: java,
              title: const Text("Java"),
              onChanged: (v) {
                setState(() {
                  java = v!;
                });
              },
            ),
            CheckboxListTile(
              value: php,
              title: const Text("PHP"),
              onChanged: (v) {
                setState(() {
                  php = v!;
                });
              },
            ),
            CheckboxListTile(
              value: js,
              title: const Text("JavaScript"),
              onChanged: (v) {
                setState(() {
                  js = v!;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ================= 8.7 =================
class Ex87 extends StatefulWidget {
  const Ex87({super.key});

  @override
  State<Ex87> createState() => _Ex87State();
}

class _Ex87State extends State<Ex87> {
  // 1. Siapkan variabel state untuk masing-masing pilihan
  bool python = false;
  bool javascript = false;
  bool php = false;
  bool java = false;

  String hasil = "Data: ";

  // 2. Buat fungsi untuk mengupdate teks hasil setiap kali kotak dicentang
  void _updateHasil() {
    setState(() {
      String dataSementara = "Data: ";
      // Menambahkan teks beserta koma sesuai dengan gambar di modul
      if (python) dataSementara += "Python, ";
      if (javascript) dataSementara += "Javascript, ";
      if (php) dataSementara += "PHP, ";
      if (java) dataSementara += "Java, ";

      hasil = dataSementara;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("8.7 Output Checkbox"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Bahasa pemrograman yang dikuasai:",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            CheckboxListTile(
              controlAffinity: ListTileControlAffinity.leading, // Pindah kotak ke kiri
              value: python,
              title: const Text("Python"),
              onChanged: (v) {
                python = v!;
                _updateHasil(); // Panggil fungsi update teks
              },
            ),
            CheckboxListTile(
              controlAffinity: ListTileControlAffinity.leading,
              value: javascript,
              title: const Text("Javascript"),
              onChanged: (v) {
                javascript = v!;
                _updateHasil();
              },
            ),
            CheckboxListTile(
              controlAffinity: ListTileControlAffinity.leading,
              value: php,
              title: const Text("PHP"),
              onChanged: (v) {
                php = v!;
                _updateHasil();
              },
            ),
            CheckboxListTile(
              controlAffinity: ListTileControlAffinity.leading,
              value: java,
              title: const Text("Java"),
              onChanged: (v) {
                java = v!;
                _updateHasil();
              },
            ),
            const SizedBox(height: 30),
            // Menampilkan teks hasil di tengah (Center)
            Center(
              child: Text(
                hasil,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= 8.8 =================
class Ex88 extends StatefulWidget {
  const Ex88({super.key});

  @override
  State<Ex88> createState() => _Ex88State();
}

class _Ex88State extends State<Ex88> {
  bool python = false;
  bool javascript = false;
  bool php = false;
  bool java = false;

  String hasil = "Data : ";

  void _updateHasil() {
    setState(() {
      String dataSementara = "Data : ";
      if (python) dataSementara += "Python, ";
      if (javascript) dataSementara += "Javascript, ";
      if (php) dataSementara += "PHP, ";
      if (java) dataSementara += "Java, ";

      hasil = dataSementara;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("8.8 CheckboxListTile"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Teks judul sekarang ada di tengah
            const Center(
              child: Text(
                "Bahasa pemrograman yang dikuasai:",
                style: TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 10),
            CheckboxListTile(
              secondary: const Icon(Icons.language), // Ikon di sebelah kiri
              activeColor: Colors.greenAccent, // Warna hijau saat dicentang
              value: python,
              title: const Text("Python"),
              onChanged: (v) {
                python = v!;
                _updateHasil();
              },
            ),
            CheckboxListTile(
              secondary: const Icon(Icons.language),
              activeColor: Colors.greenAccent,
              value: javascript,
              title: const Text("Javascript"),
              onChanged: (v) {
                javascript = v!;
                _updateHasil();
              },
            ),
            CheckboxListTile(
              secondary: const Icon(Icons.language),
              activeColor: Colors.greenAccent,
              value: php,
              title: const Text("PHP"),
              onChanged: (v) {
                php = v!;
                _updateHasil();
              },
            ),
            CheckboxListTile(
              secondary: const Icon(Icons.language),
              activeColor: Colors.greenAccent,
              value: java,
              title: const Text("Java"),
              onChanged: (v) {
                java = v!;
                _updateHasil();
              },
            ),
            const SizedBox(height: 30),
            // Menampilkan teks hasil di tengah
            Center(
              child: Text(
                hasil,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= 8.9 =================
class Ex89 extends StatefulWidget {
  const Ex89({super.key});

  @override
  State<Ex89> createState() => _Ex89State();
}

class _Ex89State extends State<Ex89> {
  String? pilihan = "Laki-laki";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.9 Radio")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Agar judul rata kiri
          children: [
            const Text(
              "Jenis Kelamin:",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            RadioListTile(
              title: const Text("Laki-laki"),
              value: "Laki-laki",
              groupValue: pilihan,
              onChanged: (v) {
                setState(() {
                  pilihan = v.toString();
                });
              },
            ),
            RadioListTile(
              title: const Text("Perempuan"),
              value: "Perempuan",
              groupValue: pilihan,
              onChanged: (v) {
                setState(() {
                  pilihan = v.toString();
                });
              },
            ),
            const SizedBox(height: 20),
            Text(
              "Pilihan: $pilihan",
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= 8.10 =================
// (Diperbaiki dari status //merah)
class Ex810 extends StatefulWidget {
  const Ex810({super.key});

  @override
  State<Ex810> createState() => _Ex810State();
}

class _Ex810State extends State<Ex810> {
  int _radioValue = 0;

  void _handleRadioValueChange(int? value) {
    setState(() {
      _radioValue = value!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.10 Radio State")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Pilih bahasa pemrograman favorit Anda:"),
            Row(
              children: [
                Radio<int>(
                  value: 0,
                  groupValue: _radioValue,
                  onChanged: _handleRadioValueChange,
                ),
                const Text("Dart"),
              ],
            ),
            Row(
              children: [
                Radio<int>(
                  value: 1,
                  groupValue: _radioValue,
                  onChanged: _handleRadioValueChange,
                ),
                const Text("Kotlin"),
              ],
            ),
            Row(
              children: [
                Radio<int>(
                  value: 2,
                  groupValue: _radioValue,
                  onChanged: _handleRadioValueChange,
                ),
                const Text("Swift"),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              "Nilai state saat ini: $_radioValue",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= 8.11 =================
class Ex811 extends StatefulWidget {
  const Ex811({super.key});

  @override
  State<Ex811> createState() => _Ex811State();
}

class _Ex811State extends State<Ex811> {
  String? pilihan = "Laki-laki";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("8.11 Radio UI"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Center(
              child: Text(
                "Jenis Kelamin :",
                style: TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 10),
            RadioListTile(
              activeColor: Colors.green, // Membuat radio button berwarna hijau
              secondary: const Icon(Icons.person), // Menambahkan ikon di sebelah kanan
              title: const Text("Laki-laki"),
              value: "Laki-laki",
              groupValue: pilihan,
              onChanged: (v) {
                setState(() {
                  pilihan = v.toString();
                });
              },
            ),
            RadioListTile(
              activeColor: Colors.green,
              secondary: const Icon(Icons.person),
              title: const Text("Perempuan"),
              value: "Perempuan",
              groupValue: pilihan,
              onChanged: (v) {
                setState(() {
                  pilihan = v.toString();
                });
              },
            ),
            const SizedBox(height: 30),
            Center(
              child: Text(
                "Anda memilih : $pilihan",
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= 8.12 =================
class Ex812 extends StatefulWidget {
  const Ex812({super.key});

  @override
  State<Ex812> createState() => _Ex812State();
}

class _Ex812State extends State<Ex812> {
  // Bikin 3 variabel state untuk masing-masing switch
  bool dataSeluler = true;
  bool modePesawat = false;
  bool wifi = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("8.12 Switch"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        child: Column(
          children: [
            SwitchListTile(
              controlAffinity: ListTileControlAffinity.leading, // Memindah switch ke kiri
              title: const Text("Data Seluler"),
              value: dataSeluler,
              onChanged: (v) {
                setState(() {
                  dataSeluler = v;
                });
              },
            ),
            // Opsional: tambah Divider jika ingin ada garis pembatas seperti di setting HP
            // const Divider(),
            SwitchListTile(
              controlAffinity: ListTileControlAffinity.leading,
              title: const Text("Mode Pesawat"),
              value: modePesawat,
              onChanged: (v) {
                setState(() {
                  modePesawat = v;
                });
              },
            ),
            SwitchListTile(
              controlAffinity: ListTileControlAffinity.leading,
              title: const Text("WIFI"),
              value: wifi,
              onChanged: (v) {
                setState(() {
                  wifi = v;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ================= 8.13 =================
// (Diperbaiki dari status //merah)
class Ex813 extends StatefulWidget {
  const Ex813({super.key});

  @override
  State<Ex813> createState() => _Ex813State();
}

class _Ex813State extends State<Ex813> {
  bool isSwitched = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.13 Switch Console")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Lihat terminal/console saat switch ditekan"),
            const SizedBox(height: 20),
            Switch(
              value: isSwitched,
              onChanged: (value) {
                setState(() {
                  isSwitched = value;
                });
                // Mencetak ke console sesuai instruksi bab
                debugPrint("Status Switch Berubah menjadi: $isSwitched");
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ================= 8.14 =================
// (Diperbaiki dari status //merah)
class Ex814 extends StatefulWidget {
  const Ex814({super.key});

  @override
  State<Ex814> createState() => _Ex814State();
}

class _Ex814State extends State<Ex814> {
  bool notifEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.14 SwitchListTile")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SwitchListTile(
          title: const Text("Terima Notifikasi"),
          subtitle: const Text("Nyalakan untuk mendapatkan pemberitahuan"),
          secondary: const Icon(Icons.notifications_active),
          value: notifEnabled,
          onChanged: (bool value) {
            setState(() {
              notifEnabled = value;
            });
          },
        ),
      ),
    );
  }
}

// ================= 8.15 =================
class Ex815 extends StatefulWidget {
  const Ex815({super.key});

  @override
  State<Ex815> createState() => _Ex815State();
}

class _Ex815State extends State<Ex815> {
  double val = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.15 Slider")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Nilai: ${val.round()}", style: const TextStyle(fontSize: 24)),
            Slider(
              value: val,
              max: 100,
              divisions: 100,
              label: val.round().toString(),
              onChanged: (v) {
                setState(() {
                  val = v;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ================= 8.16 =================
class Ex816 extends StatefulWidget {
  const Ex816({super.key});

  @override
  State<Ex816> createState() => _Ex816State();
}

class _Ex816State extends State<Ex816> {
  DateTime date = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.16 DatePicker")),
      body: Center(
        child: ElevatedButton.icon(
          icon: const Icon(Icons.calendar_today),
          label: Text("Tanggal: ${date.day}/${date.month}/${date.year}"),
          onPressed: () async {
            final d = await showDatePicker(
              context: context,
              initialDate: date,
              firstDate: DateTime(2020),
              lastDate: DateTime(2030),
            );
            if (d != null) {
              setState(() {
                date = d;
              });
            }
          },
        ),
      ),
    );
  }
}

// ================= 8.17 =================
class Ex817 extends StatefulWidget {
  const Ex817({super.key});

  @override
  State<Ex817> createState() => _Ex817State();
}

class _Ex817State extends State<Ex817> {
  TimeOfDay time = TimeOfDay.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.17 TimePicker")),
      body: Center(
        child: ElevatedButton.icon(
          icon: const Icon(Icons.access_time),
          label: Text("Waktu: ${time.format(context)}"),
          onPressed: () async {
            final t = await showTimePicker(context: context, initialTime: time);
            if (t != null) {
              setState(() {
                time = t;
              });
            }
          },
        ),
      ),
    );
  }
}

// ================= 8.18 =================
class Ex818 extends StatelessWidget {
  const Ex818({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.18 Button")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {},
              child: const Text("Elevated Button"),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () {},
              child: const Text("Outlined Button"),
            ),
            const SizedBox(height: 10),
            TextButton(onPressed: () {}, child: const Text("Text Button")),
          ],
        ),
      ),
    );
  }
}

// ================= 8.19 =================
// (Diperbaiki dari status //merah)
class Ex819 extends StatelessWidget {
  const Ex819({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.19 IconButton")),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              icon: const Icon(Icons.volume_up),
              tooltip: 'Increase volume',
              iconSize: 40,
              color: Colors.blue,
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.favorite),
              tooltip: 'Like',
              iconSize: 40,
              color: Colors.red,
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.share),
              tooltip: 'Share',
              iconSize: 40,
              color: Colors.green,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}

// ================= 8.20 =================
// (Diperbaiki dari status //merah)
class Ex820 extends StatelessWidget {
  const Ex820({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.20 FAB (Floating Action Button)")),
      body: const Center(
        child: Text(
          "Perhatikan tombol bulat di pojok kanan bawah",
          style: TextStyle(fontSize: 16),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('FAB Ditekan!')));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

// ================= 8.21 =================
// (Diperbaiki dari status //merah)
class Ex821 extends StatelessWidget {
  const Ex821({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.21 FAB Extended")),
      body: const Center(
        child: Text(
          "Perhatikan tombol extended di pojok kanan bawah",
          style: TextStyle(fontSize: 16),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Menyimpan data...')));
        },
        icon: const Icon(Icons.save),
        label: const Text("Simpan Data"),
      ),
    );
  }
}

// ================= 8.22 =================
class Ex822 extends StatefulWidget {
  const Ex822({super.key});

  @override
  State<Ex822> createState() => _Ex822State();
}

class _Ex822State extends State<Ex822> {
  // Nilai awal dropdown (harus sama persis dengan salah satu item di list)
  String? val = "Bengkalis";

  // Daftar pilihan kecamatan
  final List<String> daftarKecamatan = [
    "Bengkalis",
    "Bantan",
    "Siak Kecil",
    "Rupat",
    "Rupat Utara",
    "Bukit Batu",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.22 Dropdown")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Teks label di sebelah kiri
            const Padding(
              padding: EdgeInsets.only(top: 15.0), // Biar sejajar dengan teks dropdown
              child: Text(
                "Pilih Kecamatan : ",
                style: TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(width: 10),

            // Widget Dropdown
            DropdownButton<String>(
              value: val,
              elevation: 16,
              onChanged: (String? newValue) {
                setState(() {
                  val = newValue;
                });
              },
              // Me-mapping list daftarKecamatan menjadi item Dropdown
              items: daftarKecamatan.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Row(
                    children: [
                      // Ikon gedung di dalam dropdown
                      const Icon(Icons.location_city, color: Colors.black54),
                      const SizedBox(width: 10),
                      Text(value, style: const TextStyle(fontSize: 16)),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= 8.23 =================
// (Diperbaiki dari status //merah)
class Ex823 extends StatelessWidget {
  const Ex823({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.23 Container")),
      body: Center(
        child: Container(
          color: Colors.blue,
          child: const Text(
            "RPL Polbeng",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    );
  }
}

// ================= 8.24 =================
// (Diperbaiki dari status //merah)
class Ex824 extends StatelessWidget {
  const Ex824({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.24 Width Height")),
      body: Center(
        child: Container(
          width: 250,
          height: 250,
          color: Colors.orange,
          child: const Center(
            child: Text(
              "250 x 250",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ================= 8.25 =================
// (Diperbaiki dari status //merah)
class Ex825 extends StatelessWidget {
  const Ex825({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.25 Padding")),
      body: Center(
        child: Container(
          color: Colors.green,
          // Menerapkan padding agar teks tidak menempel ke tepi container
          padding: const EdgeInsets.all(40.0),
          child: const Text(
            "Teks ini memiliki padding 40",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    );
  }
}

// ================= 8.26 =================
// (Diperbaiki dari status //merah)
class Ex826 extends StatelessWidget {
  const Ex826({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.26 Margin")),
      body: Container(
        color: Colors.red,
        // Menerapkan margin agar container memiliki jarak dari tepi layar
        margin: const EdgeInsets.all(40.0),
        child: const Center(
          child: Text(
            "Container ini memiliki margin 40 dari luar",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    );
  }
}

// ================= 8.27 =================
class Ex827 extends StatefulWidget {
  const Ex827({super.key});

  @override
  State<Ex827> createState() => _Ex827State();
}

class _Ex827State extends State<Ex827> {
  // Membuat daftar angka 1 sampai 20
  List<int> daftarItem = List<int>.generate(20, (i) => i + 1);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.27 ListView")),
      // Menggunakan separated biar ada garis pembatas abu-abu seperti di gambar
      body: ListView.separated(
        itemCount: daftarItem.length,
        separatorBuilder: (context, index) => const Divider(height: 1, color: Colors.black12),
        itemBuilder: (context, index) {
          return ListTile(
            // Ikon bintang di kiri dengan warna kuning
            leading: const Icon(
              Icons.star,
              color: Colors.amber,
            ),
            title: Text("Item ${daftarItem[index]}"),
            // Tombol Delete di kanan dengan warna merah
            trailing: IconButton(
              icon: const Icon(
                Icons.delete,
                color: Colors.redAccent,
              ),
              onPressed: () {
                // Menyimpan nama item sebelum dihapus untuk ditampilkan di pop-up
                int itemDihapus = daftarItem[index];

                // Proses menghapus item dari list
                setState(() {
                  daftarItem.removeAt(index);
                });

                // Menampilkan pop-up kecil (SnackBar) di bawah layar
                ScaffoldMessenger.of(context).clearSnackBars();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Item $itemDihapus berhasil dihapus!"),
                    duration: const Duration(seconds: 1),
                    backgroundColor: Colors.redAccent,
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// ================= 8.30 =================
class Ex830 extends StatelessWidget {
  const Ex830({super.key});

  // Pastikan list ini sesuai dengan nama file di folder images/ kamu
  final List<String> icons = const [
    "facebook",
    "instagram",
    "youtube",
    "twitter",
    "whatsapp",
    "linkedin",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.30 GridView")),
      body: GridView.count(
        crossAxisCount: 3,
        children: icons.map((e) {
          return Card(
            elevation: 3,
            margin: const EdgeInsets.all(8),
            child: Padding(
              padding: const EdgeInsets.all(10),
              // MEMAKAI IMAGE ASSET SESUAI KODE ASLI KAMU
              // Pastikan folder "images" sudah didaftarkan di pubspec.yaml
              child: Image.asset("images/$e.png"),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ================= 8.31 =================
class Ex831 extends StatelessWidget {
  const Ex831({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.31 Card")),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: 10,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: Text("Pengguna $index"),
              subtitle: const Text("Keterangan detail..."),
              trailing: const Icon(Icons.delete, color: Colors.red),
            ),
          );
        },
      ),
    );
  }
}

// ================= 8.33 =================
class Ex833 extends StatelessWidget {
  const Ex833({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.33 Expanded")),
      body: Row(
        children: [
          Expanded(child: Container(color: Colors.red)),
          Expanded(child: Container(color: Colors.blue)),
          Expanded(child: Container(color: Colors.green)),
        ],
      ),
    );
  }
}

// ================= 8.34 =================
class Ex834 extends StatelessWidget {
  const Ex834({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.34 Flex")),
      body: Row(
        children: [
          Expanded(flex: 1, child: Container(color: Colors.red)),
          Expanded(flex: 2, child: Container(color: Colors.blue)),
          Expanded(flex: 3, child: Container(color: Colors.green)),
        ],
      ),
    );
  }
}

// ================= 8.35 =================
class Ex835 extends StatelessWidget {
  const Ex835({super.key});

  // Fungsi bantuan untuk membuat kotak agar kodingan tidak panjang & berulang
  Widget _buildBox(String text, bool isExpanded) {
    return Container(
      height: 60, // Menyesuaikan proporsi tinggi seperti di gambar
      margin: const EdgeInsets.all(1.0), // Memberikan efek garis putih pembatas
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      alignment: Alignment.centerLeft, // Teks rata kiri
      // Menggunakan warna Teal seperti di modul
      color: isExpanded ? Colors.teal : Colors.tealAccent.shade100,
      child: Text(
        text,
        style: TextStyle(
          // Memastikan kontras teks aman walau aplikasi berganti ke Dark Mode
          color: isExpanded ? Colors.white : Colors.teal.shade900,
          fontSize: 16,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.35 Expanded vs Flexible")),
      body: Column(
        children: [
          // Baris 1: Expanded (kiri) & Flexible (kanan)
          Row(
            children: [
              Expanded(child: _buildBox("Expanded", true)),
              Flexible(child: _buildBox("Flexible", false)),
            ],
          ),

          // Baris 2: Expanded (kiri) & Expanded (kanan)
          Row(
            children: [
              Expanded(child: _buildBox("Expanded", true)),
              Expanded(child: _buildBox("Expanded", true)),
            ],
          ),

          // Baris 3: Flexible (kiri) & Flexible (kanan)
          Row(
            children: [
              Flexible(child: _buildBox("Flexible", false)),
              Flexible(child: _buildBox("Flexible", false)),
            ],
          ),

          // Baris 4: Flexible (kiri) & Expanded (kanan)
          Row(
            children: [
              Flexible(child: _buildBox("Flexible", false)),
              Expanded(child: _buildBox("Expanded", true)),
            ],
          ),
        ],
      ),
    );
  }
}

// ================= 8.36 =================
class Ex836 extends StatelessWidget {
  const Ex836({super.key});

  @override
  Widget build(BuildContext context) {
    var o = MediaQuery.of(context).orientation;
    return Scaffold(
      appBar: AppBar(title: const Text("8.36 Portrait")),
      body: Center(
        child: Text(
          "Orientation Saat Ini:\n${o.name.toUpperCase()}",
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

// ================= 8.37 =================
class Ex837 extends StatelessWidget {
  const Ex837({super.key});

  @override
  Widget build(BuildContext context) {
    var o = MediaQuery.of(context).orientation;
    return Scaffold(
      appBar: AppBar(title: const Text("8.37 Landscape")),
      body: Center(
        child: Text(
          "Coba putar layar HP Anda:\n${o.name.toUpperCase()}",
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

// ================= 8.38 =================
class Ex838 extends StatelessWidget {
  const Ex838({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.38 MQ vs LB")),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Center(
            child: Text(
              "Lebar LayoutBuilder:\n${constraints.maxWidth}",
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20),
            ),
          );
        },
      ),
    );
  }
}

// ================= 8.39 =================
class Ex839 extends StatelessWidget {
  const Ex839({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.39 Layout Full")),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            color: Colors.brown,
            width: constraints.maxWidth,
            height: 150,
            child: const Center(
              child: Text("Full Width", style: TextStyle(color: Colors.white)),
            ),
          );
        },
      ),
    );
  }
}

// ================= 8.40 =================
class Ex840 extends StatelessWidget {
  const Ex840({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.40 Layout Half")),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            color: Colors.brown,
            width: constraints.maxWidth / 2, // Setengah lebar
            height: 150,
            child: const Center(
              child: Text("Half Width", style: TextStyle(color: Colors.white)),
            ),
          );
        },
      ),
    );
  }
}

// ================= 8.41 =================
class Ex841 extends StatelessWidget {
  const Ex841({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.41 Layout Small")),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            color: Colors.brown,
            width: 100, // Fixed width
            height: 150,
            child: const Center(
              child: Text(
                "Small Width (100)",
                style: TextStyle(color: Colors.white),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ================= 8.42 =================
class Ex842 extends StatelessWidget {
  const Ex842({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.42 AlertDialog")),
      body: Center(
        child: ElevatedButton(
          child: const Text("Show Dialog"),
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text("Peringatan"),
                content: const Text("Ini adalah isi dari AlertDialog."),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Tutup"),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// ================= 8.43 =================
class Ex843 extends StatefulWidget {
  const Ex843({super.key});

  @override
  State<Ex843> createState() => _Ex843State();
}

class _Ex843State extends State<Ex843> {
  // Variabel buat nampung teks hasil ketikan/pilihan. Awalnya dibikin kosong.
  String hasilPilihan = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.43 SimpleDialog")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Biar tombol sama teks posisinya pas di tengah layar
          children: [
            ElevatedButton(
              child: const Text("Show dialog"),
              onPressed: () async {
                // Panggil pop-up dan tunggu aksi dari user (pake await)
                final result = await showDialog<String>(
                  context: context,
                  builder: (context) => AlertDialog(
                    // Di modul bilangnya SimpleDialog, tapi gambarnya fix AlertDialog. Aku pake ini biar UI-nya persis.
                    backgroundColor: Theme.of(context).scaffoldBackgroundColor, // Jaga-jaga biar background pop-up tetep jelas pas Dark Mode nyala
                    title: const Text("Konfirmasi"),
                    content: const Text("Anda ingin keluar dari Aplikasi?"),
                    actions: [
                      // Tombol Ya
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context, "Ya"), // Lempar nilai "Ya" pas ditutup
                        child: const Text("Ya"),
                      ),
                      // Tombol Tidak
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context, "Tidak"), // Lempar nilai "Tidak" pas ditutup
                        child: const Text("Tidak"),
                      ),
                    ],
                  ),
                );

                // Ngecek: kalau user milih tombol (nggak klik sembarang di luar kotak dialog)
                // maka update teks yang ada di bawah tombol
                if (result != null) {
                  setState(() {
                    hasilPilihan = "Anda memilih: $result";
                  });
                }
              },
            ),
            const SizedBox(height: 20), // Kasih jarak dikit biar nggak nempel

            // Tempat nampilin teks outputnya
            Text(
              hasilPilihan,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
// ================= 8.47 =================
class Ex847 extends StatelessWidget {
  const Ex847({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.47 Custom Font")),
      body: SizedBox(
        width: double.infinity, // Biar column mengambil lebar penuh layar
        child: Padding(
          padding: const EdgeInsets.only(top: 20.0), // Kasih jarak sedikit dari AppBar
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center, // Bikin teks di tengah
            children: const [
              Text(
                "PlayfairDisplay-Regular",
                style: TextStyle(
                  fontSize: 22,
                  fontFamily: 'PlayfairDisplay', // Memanggil font Regular
                ),
              ),
              SizedBox(height: 15),
              Text(
                "PlayfairDisplay-Italic",
                style: TextStyle(
                  fontSize: 22,
                  fontFamily: 'PlayfairDisplay',
                  fontStyle: FontStyle.italic, // Memanggil variasi Italic
                ),
              ),
              SizedBox(height: 15),
              Text(
                "PlayfairDisplay-Bold",
                style: TextStyle(
                  fontSize: 22,
                  fontFamily: 'PlayfairDisplay',
                  fontWeight: FontWeight.bold, // Memanggil variasi Bold
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
// ================= 8.48 =================
class Ex848 extends StatelessWidget {
  const Ex848({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.48 Theme Font")),
      // Membungkus Body dengan Theme untuk mendemonstrasikan implementasi font ke Tema Aplikasi
      body: Theme(
        // Kuncinya di sini: Kita timpa textTheme bawaan dengan PlayfairDisplay.
        // Dengan .apply(), warna font tetap mengikuti setting bawaan sistem (mendukung Dark Mode).
        data: Theme.of(context).copyWith(
          textTheme: Theme.of(context).textTheme.apply(
            fontFamily: 'PlayfairDisplay',
          ),
        ),
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.only(top: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: const [
                // Perhatikan: Tidak ada lagi deklarasi "fontFamily" di bawah ini!
                // Semuanya otomatis ngikut dari widget Theme di atas.
                Text(
                  "PlayfairDisplay-Regular",
                  style: TextStyle(fontSize: 22),
                ),
                SizedBox(height: 15),
                Text(
                  "PlayfairDisplay-Italic",
                  style: TextStyle(
                    fontSize: 22,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  "PlayfairDisplay-Bold",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ================= 8.49 =================
// (Diperbaiki dari status //merah - Kombinasi Controller & TimePicker)
class Ex849 extends StatefulWidget {
  const Ex849({super.key});

  @override
  State<Ex849> createState() => _Ex849State();
}

class _Ex849State extends State<Ex849> {
  final TextEditingController textCtrl = TextEditingController();
  TimeOfDay? selectedTime;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.49 Controller + Time")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: textCtrl,
              decoration: const InputDecoration(
                labelText: "Nama Agenda",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.timer),
              label: const Text("Pilih Waktu & Tampilkan"),
              onPressed: () async {
                final TimeOfDay? t = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
                if (t != null) {
                  setState(() {
                    selectedTime = t;
                  });
                  // Menampilkan dialog gabungan
                  if (!context.mounted) return;
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text("Agenda Disimpan"),
                      content: Text(
                        "Agenda: ${textCtrl.text}\nWaktu: ${t.format(context)}",
                      ),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ================= 8.50 =================
// (Diperbaiki dari status //merah - Kombinasi Dropdown & Button)
class Ex850 extends StatefulWidget {
  const Ex850({super.key});

  @override
  State<Ex850> createState() => _Ex850State();
}

class _Ex850State extends State<Ex850> {
  String? dropdownValue = "React Native";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.50 Button + Dropdown")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Pilih Framework Favorit Anda:"),
            const SizedBox(height: 10),
            DropdownButton<String>(
              value: dropdownValue,
              items: <String>['Flutter', 'React Native', 'Ionic'].map((
                String value,
              ) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  dropdownValue = newValue;
                });
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Anda memilih: $dropdownValue')),
                );
              },
              child: const Text("Kirim Pilihan"),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= 8.52 =================
// (Diperbaiki dari status //merah - Kombinasi Grid & Dialog)
class Ex852 extends StatelessWidget {
  const Ex852({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.52 Grid + Dialog")),
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 kolom
        ),
        itemCount: 6,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Info Item"),
                  content: Text("Anda baru saja menekan Kotak Nomor $index"),
                ),
              );
            },
            child: Card(
              color: Colors.blue.shade100,
              margin: const EdgeInsets.all(10),
              child: Center(
                child: Text(
                  "Kotak $index",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ================= 8.53 =================
// (Diperbaiki dari status //merah - Kombinasi Expanded & Font Custom)
class Ex853 extends StatelessWidget {
  const Ex853({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.53 Font + Expanded")),
      body: Row(
        children: [
          Expanded(
            child: Container(
              color: Colors.teal.shade100,
              child: const Center(
                child: Text(
                  "SISI KIRI",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.orange.shade100,
              child: const Center(
                child: Text(
                  "SISI KANAN",
                  style: TextStyle(
                    fontSize: 24,
                    fontStyle: FontStyle.italic,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ================= 8.54 =================
// (Diperbaiki dari status //merah - Kombinasi Flexible & MediaQuery)
class Ex854 extends StatelessWidget {
  const Ex854({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(title: const Text("8.54 Flexible + MQ")),
      body: Column(
        children: [
          Container(
            width: screenWidth, // Memakai MediaQuery untuk full width
            height: 100,
            color: Colors.deepPurple,
            child: const Center(
              child: Text(
                "Lebar Penuh Layar (MediaQuery)",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ),
          Flexible(
            // Memakai Flexible untuk sisa layar
            child: Container(
              color: Colors.amber,
              child: const Center(
                child: Text(
                  "Sisa Ruang Layar (Flexible)",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ================= 8.55 =================
class Ex855 extends StatelessWidget {
  const Ex855({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.55 MQ + LB")),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final mqWidth = MediaQuery.of(context).size.width;
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Lebar dari MediaQuery:\n${mqWidth.toStringAsFixed(1)}",
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18, color: Colors.blue),
                ),
                const SizedBox(height: 30),
                Text(
                  "Lebar dari LayoutBuilder:\n${constraints.maxWidth.toStringAsFixed(1)}",
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18, color: Colors.green),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ================= 8.56 =================
// (Diperbaiki dari status //merah - Layout Dinamis)
class Ex856 extends StatelessWidget {
  const Ex856({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("8.56 Layout Dinamis")),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Jika layar lebar (misal di-rotate landscape) > 600
          if (constraints.maxWidth > 600) {
            return Row(
              children: [
                Expanded(
                  child: Container(
                    color: Colors.red,
                    child: const Center(child: Text("Kiri")),
                  ),
                ),
                Expanded(
                  child: Container(
                    color: Colors.blue,
                    child: const Center(
                      child: Text(
                        "Kanan",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            );
          } else {
            // Jika layar sempit (portrait)
            return Column(
              children: [
                Expanded(
                  child: Container(
                    color: Colors.red,
                    child: const Center(child: Text("Atas")),
                  ),
                ),
                Expanded(
                  child: Container(
                    color: Colors.blue,
                    child: const Center(
                      child: Text(
                        "Bawah",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }
}

// ================= EVALUASI =================
class ExEvaluasi extends StatelessWidget {
  const ExEvaluasi({super.key});

  @override
  Widget build(BuildContext context) {
    // Mengecek apakah aplikasi sedang dalam Dark Mode atau Light Mode
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Menjawab Soal No. 3: Membungkus halaman dengan Theme untuk menerapkan Josefin Sans
    return Theme(
      data: Theme.of(context).copyWith(
        textTheme: Theme.of(context).textTheme.apply(
          fontFamily: 'JosefinSans',
        ),
      ),
      child: Scaffold(
        appBar: AppBar(title: const Text("Evaluasi (Visi & Misi)")),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // KOTAK VISI
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  // Mengatur warna background agar aman dan kontras di Dark Mode
                  color: isDark ? Colors.blue.withOpacity(0.1) : Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: isDark ? Colors.blue.shade700 : Colors.blue.shade200,
                    width: 2,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 5,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.visibility,
                          color: isDark ? Colors.lightBlueAccent : Colors.blue,
                          size: 28,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          "Visi",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.lightBlueAccent : Colors.blue,
                          ),
                        ),
                      ],
                    ),
                    Divider(
                      color: isDark ? Colors.lightBlueAccent : Colors.blue,
                      thickness: 1.5,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Prodi D4 Rekayasa Perangkat Lunak yang telah ditetapkan oleh Direktur Politeknik Negeri Bengkalis melalui surat keputusan No. 2061/PL31/TU/2016 adalah \"Menjadi Program Studi vokasi yang menghasilkan lulusan bidang rekayasa perangkat lunak berstandar Nasional dan menuju reputasi Internasional pada tahun 2020\"",
                      textAlign: TextAlign.justify,
                      style: TextStyle(height: 1.6, fontSize: 16),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // KOTAK MISI
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: isDark ? Colors.green.withOpacity(0.1) : Colors.green.shade50,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: isDark ? Colors.green.shade700 : Colors.green.shade200,
                    width: 2,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 5,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.flag,
                          color: isDark ? Colors.lightGreenAccent : Colors.green,
                          size: 28,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          "Misi",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.lightGreenAccent : Colors.green,
                          ),
                        ),
                      ],
                    ),
                    Divider(
                      color: isDark ? Colors.lightGreenAccent : Colors.green,
                      thickness: 1.5,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "1. Menyelenggarakan pendidikan dan meningkatkan kemampuan mahasiswa dalam menerapkan Ilmu Pengetahuan dan Teknologi Rekayasa Perangkat Lunak bidang Rekayasa web dan Aplikasi mobile untuk meningkatkan daya saing yang tinggi.",
                      style: TextStyle(height: 1.6, fontSize: 16),
                      textAlign: TextAlign.justify,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "2. Menciptakan, mengembangkan dan menerapkan ilmu pengetahuan dan teknologi untuk menghasilkan produk unggulan rekayasa perangkat lunak.",
                      style: TextStyle(height: 1.6, fontSize: 16),
                      textAlign: TextAlign.justify,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "3. Meningkatkan pemanfaatan teknologi informasi dalam mengatasi permasalahan-permasalahan di lingkungan internal maupun lingkungan eksternal (industri, pemerintah dan masyarakat umum).",
                      style: TextStyle(height: 1.6, fontSize: 16),
                      textAlign: TextAlign.justify,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "4. Melaksanakan dan mengembangkan desain dan jejaring kerjasama bidang rekayasa perangkat lunak yang berkelanjutan dengan institusi dalam dan luar negeri.",
                      style: TextStyle(height: 1.6, fontSize: 16),
                      textAlign: TextAlign.justify,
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

