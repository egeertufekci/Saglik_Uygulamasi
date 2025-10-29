import 'package:flutter/material.dart';

void main() {
  runApp(SaglikApp());
}

class SaglikApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sağlık Takip Uygulaması',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: AnaSayfa(),
    );
  }
}

class AnaSayfa extends StatefulWidget {
  @override
  _AnaSayfaState createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  int _currentIndex = 0;

  final List<Widget> _sayfalar = [
    SuTakipSayfasi(),
    AdimKaloriSayfasi(),
    AktiviteSayfasi(),
    ProfilSayfasi(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sağlık Takip'),
      ),
      body: _sayfalar[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.teal[800],
        unselectedItemColor: Colors.grey[600],
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.local_drink), label: 'Su Takip'),
          BottomNavigationBarItem(icon: Icon(Icons.directions_walk), label: 'Adım & Kalori'),
          BottomNavigationBarItem(icon: Icon(Icons.fitness_center), label: 'Aktivite'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

// --- Su Takip Sayfası ---
class SuTakipSayfasi extends StatefulWidget {
  @override
  _SuTakipSayfasiState createState() => _SuTakipSayfasiState();
}

class _SuTakipSayfasiState extends State<SuTakipSayfasi> {
  double suMiktari = 0.0; // litre cinsinden

  void suArttir() {
    setState(() {
      suMiktari += 0.1;
      if (suMiktari > 10) suMiktari = 10;
    });
  }

  void suAzalt() {
    setState(() {
      suMiktari -= 0.1;
      if (suMiktari < 0) suMiktari = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Günlük İçilen Su Miktarı',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal[700]),
            ),
            SizedBox(height: 20),
            Text(
              '${suMiktari.toStringAsFixed(1)} litre',
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.blueAccent),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: suAzalt,
                  child: Icon(Icons.remove),
                  style: ElevatedButton.styleFrom(
                    shape: CircleBorder(), backgroundColor: Colors.blueAccent.withOpacity(0.7),
                    padding: EdgeInsets.all(16),
                  ),
                ),
                SizedBox(width: 30),
                ElevatedButton(
                  onPressed: suArttir,
                  child: Icon(Icons.add),
                  style: ElevatedButton.styleFrom(
                    shape: CircleBorder(), backgroundColor: Colors.blueAccent,
                    padding: EdgeInsets.all(16),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// --- Adım ve Kalori Takip Sayfası ---
class AdimKaloriSayfasi extends StatefulWidget {
  @override
  _AdimKaloriSayfasiState createState() => _AdimKaloriSayfasiState();
}

class _AdimKaloriSayfasiState extends State<AdimKaloriSayfasi> {
  final TextEditingController adimController = TextEditingController();
  final TextEditingController kaloriController = TextEditingController();

  int adimSayisi = 0;
  int kalori = 0;

  void hesapla() {
    setState(() {
      adimSayisi = int.tryParse(adimController.text) ?? 0;
      kalori = int.tryParse(kaloriController.text) ?? 0;
    });
  }

  String kategori() {
    if (adimSayisi >= 10000 && kalori >= 500) {
      return "Harika! Çok aktifsin.";
    } else if (adimSayisi >= 5000) {
      return "İyi gidiyorsun, biraz daha artırabilirsin.";
    } else {
      return "Daha fazla hareket etmelisin.";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          Text('Günlük Adım Sayısı ve Yakılan Kalori', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal[700])),
          SizedBox(height: 20),
          TextField(
            controller: adimController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Adım Sayısı',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.directions_walk),
            ),
            maxLength: 6,
          ),
          SizedBox(height: 16),
          TextField(
            controller: kaloriController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Yakılan Kalori',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.local_fire_department),
            ),
            maxLength: 6,
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: hesapla,
            child: Text('Hesapla'),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
          ),
          SizedBox(height: 20),
          if (adimSayisi > 0 || kalori > 0)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Adım Sayısı: $adimSayisi', style: TextStyle(fontSize: 18)),
                Text('Yakılan Kalori: $kalori', style: TextStyle(fontSize: 18)),
                SizedBox(height: 10),
                Text(kategori(), style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.teal[900])),
              ],
            ),
        ],
      ),
    );
  }
}

// --- Aktivite Sayfası ---
class AktiviteSayfasi extends StatefulWidget {
  @override
  _AktiviteSayfasiState createState() => _AktiviteSayfasiState();
}

class _AktiviteSayfasiState extends State<AktiviteSayfasi> {
  final TextEditingController aktiviteAdiController = TextEditingController();
  final TextEditingController sureController = TextEditingController();

  List<Map<String, dynamic>> aktiviteler = [];

  void aktiviteEkle() {
    final adi = aktiviteAdiController.text.trim();
    final sure = int.tryParse(sureController.text.trim()) ?? 0;

    if (adi.isEmpty || sure <= 0) return;

    setState(() {
      aktiviteler.add({'ad': adi, 'sure': sure});
      aktiviteAdiController.clear();
      sureController.clear();
    });
  }

  void aktiviteSil(int index) {
    setState(() {
      aktiviteler.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text('Aktivite Ekle', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal[700])),
          SizedBox(height: 10),
          TextField(
            controller: aktiviteAdiController,
            decoration: InputDecoration(
              labelText: 'Aktivite Adı',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.fitness_center),
            ),
          ),
          SizedBox(height: 10),
          TextField(
            controller: sureController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Süre (dakika)',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.timer),
            ),
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: aktiviteEkle,
            child: Text('Ekle'),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
          ),
          SizedBox(height: 20),
          Expanded(
            child: aktiviteler.isEmpty
                ? Center(child: Text('Henüz aktivite yok.', style: TextStyle(fontSize: 16)))
                : ListView.builder(
              itemCount: aktiviteler.length,
              itemBuilder: (context, index) {
                final aktivite = aktiviteler[index];
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 6),
                  child: ListTile(
                    title: Text(aktivite['ad']),
                    subtitle: Text('${aktivite['sure']} dakika'),
                    trailing: IconButton(
                      icon: Icon(Icons.delete, color: Colors.redAccent),
                      onPressed: () => aktiviteSil(index),
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}

// --- Profil Sayfası ---
class ProfilSayfasi extends StatefulWidget {
  @override
  _ProfilSayfasiState createState() => _ProfilSayfasiState();
}

class _ProfilSayfasiState extends State<ProfilSayfasi> {
  final TextEditingController boyController = TextEditingController();
  final TextEditingController kiloController = TextEditingController();
  final TextEditingController yasController = TextEditingController();

  double? boyCm;
  double? kiloKg;
  int? yas;

  double? _bmi;

  void hesaplaBMI() {
    if (boyCm == null || kiloKg == null || boyCm == 0) {
      setState(() {
        _bmi = null;
      });
      return;
    }

    final boyM = boyCm! / 100;
    final bmi = kiloKg! / (boyM * boyM);

    setState(() {
      _bmi = bmi;
    });
  }

  String bmiKategori(double bmi) {
    if (bmi < 18.5) return "Zayıf";
    else if (bmi < 25) return "Normal";
    else if (bmi < 30) return "Fazla Kilolu";
    else return "Obez";
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          Text('Profil', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal[700])),
          SizedBox(height: 20),
          _inputAlan("Boy (cm)", Icons.height, boyController, (val) {
            boyCm = double.tryParse(val);
            hesaplaBMI();
          }),
          SizedBox(height: 16),
          _inputAlan("Kilo (kg)", Icons.monitor_weight, kiloController, (val) {
            kiloKg = double.tryParse(val);
            hesaplaBMI();
          }),
          SizedBox(height: 16),
          _inputAlan("Yaş", Icons.cake, yasController, (val) {
            yas = int.tryParse(val);
            setState(() {});
          }),
          SizedBox(height: 30),
          if (_bmi == null)
            Text("Boy ve kilo giriniz.", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600))
          else ...[
            Text("BMI: ${_bmi!.toStringAsFixed(2)}", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text("Kategori: ${bmiKategori(_bmi!)}",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.teal[700])),
          ],
          if (yas != null) ...[
            SizedBox(height: 20),
            Text("Yaşınız: $yas", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400, color: Colors.teal[900])),
          ],
        ],
      ),
    );
  }

  Widget _inputAlan(
      String label, IconData icon, TextEditingController controller, void Function(String) onChanged) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(),
        counterText: '',
      ),
      maxLength: 3,
      onChanged: onChanged,
    );
  }
}
