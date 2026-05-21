import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(const GreenFitApp());
}

class GreenFitApp extends StatelessWidget {
  const GreenFitApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title : 'GreenFit',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFF121212),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1A1A1A),
          elevation: 0,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

// слабке ворнінг сос, розібратися
class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }


  static final List<Widget> _widgetOptions = <Widget>[
    const HomeScreen(),
    const KursScreen(),
    const EcoScreen(),
    const ProfileScreen(),
  ];

  // 6 помилок????? чому не оверлеп???
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset('assets/logo.png', height: 35),
            const SizedBox(width: 10),
            const Text('Green', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
            const Text('Fit', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.notifications_none), onPressed: () {})
        ],
      ),

      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1A1A1A),
        type: BottomNavigationBarType.fixed,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.fitness_center), label: 'Kurse'),
          BottomNavigationBarItem(icon: Icon(Icons.bolt), label: 'Eco'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
      ),
    );
  }
}

//Для користувача
class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Hallo, Tobias! 👋', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text('Bereit für dein nächstes Eco-Workout?', style: TextStyle(color: Colors.grey, fontSize: 16)),
          const SizedBox(height: 30),
          
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: const Color(0xFF2D2D2D), borderRadius: BorderRadius.circular(15)),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
                  child: const Icon(Icons.qr_code_2, size: 70, color: Colors.black),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Dein Studio Check-in', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                      SizedBox(height: 8),
                      Text('Halte diesen Code an den Scanner. (Paperless)', style: TextStyle(color: Colors.grey, fontSize: 13)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 30),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF1A1A1A), Color(0xFF2D2D2D)]),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.green, width: 2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(

                  children: const [
                    Icon(Icons.bolt, color: Colors.yellowAccent, size: 30),
                    SizedBox(width: 10),
                    Text('Sweat for Discount', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
                  ],
                ),
                const SizedBox(height: 15),
                const Text('Dein Status in diesem Monat:', style: TextStyle(color: Colors.grey, fontSize: 15)),
                const SizedBox(height: 15),

                Stack(
                  children: [
                    Container(height: 30, width: double.infinity, decoration: BoxDecoration(color: Colors.grey.shade800, borderRadius: BorderRadius.circular(15))),
                    FractionallySizedBox(
                      widthFactor: 12.5 / 15.0,
                      child: Container(height: 30, decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(15))),
                    ),
                    const Positioned.fill(child: Center(child: Text('12.5 / 15 kWh', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 14)))),
                  ],
                ),
                const SizedBox(height: 20),
                const Text('Noch 2.5 kWh bis zu deinem 5,00 € Rabatt!', style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 15)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Які є ще ідеї для тренерів взагалі???? переглянути
class KursScreen extends StatelessWidget {
  const KursScreen({Key? key}) : super(key: key);

  Widget _buildKursCard(String time, String title, String trainer, int spots, bool isEco) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF2D2D2D),
        borderRadius: BorderRadius.circular(15),
        border: isEco ? Border.all(color: Colors.green, width: 1) : null,
      ),
      child: Row(
        children: [
          Text(time, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.greenAccent)),
          const SizedBox(width: 20),
          Expanded(
            child : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children : [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 5),
                Text('Trainer: $trainer', style: const TextStyle(color: Colors.grey, fontSize: 14)),
              ],
            ),
          ),
          Column(
            children: [
              Text('$spots Plätze frei', style: const TextStyle(color: Colors.orangeAccent, fontSize: 12)),
              const SizedBox(height: 5),
              ElevatedButton( onPressed: () {},
                style : ElevatedButton.styleFrom(backgroundColor: Colors.green, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
                child: const Text('Buchen'),
              )
            ],
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20.0),
      children: [
        const Text('Kursplan 📅', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        const Text('Buche hier deine Sessions bei unseren Freelance-Trainern.', style: TextStyle(color: Colors.grey, fontSize: 15)),
        const SizedBox(height: 30),
        _buildKursCard('17:00', 'Eco-Spinning', 'Sarah', 4, true),
        _buildKursCard('18:30', 'Yoga Relax', 'Anna (Freelancer)', 12, false),
        _buildKursCard('19:45', 'Pilates Intense', 'Markus', 2, false),
      ],
    );
  }
}

class EcoScreen extends StatefulWidget {
  const EcoScreen({Key? key}) : super(key: key);
  @override
  State<EcoScreen> createState() => _EcoScreenState();
}

class _EcoScreenState extends State<EcoScreen> {
  double totalKwh = 1424.50;
  late Timer _timer;

  @override
  void initState() {
    super.initState();

    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      setState(() { totalKwh += 0.05; });
    });
  }

  @override
  void dispose() { 
    _timer.cancel(); 
    super.dispose(); 
  }

  @override
  Widget build(BuildContext context) {
    double co2Saved = totalKwh * 0.456;
    int treesSaved = (co2Saved / 21.6).floor(); 

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Statistik 🌍', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text('So viel saubere Energie haben unsere Mitglieder diesen Monat im Studio Leipzig produziert:', style: TextStyle(color: Colors.grey, fontSize: 15)),
          const SizedBox(height: 30),

// не знаю, спитати джіміні

          Container(
            width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
            decoration: BoxDecoration(color: const Color(0xFF1A1A1A), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.green, width: 2)),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [Icon(Icons.circle, color: Colors.redAccent, size: 12), SizedBox(width: 8), Text('LIVE', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, letterSpacing: 2))],
                ),
                const SizedBox(height: 15),
                Text('${totalKwh.toStringAsFixed(2)} kWh', style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white)),
                const SizedBox(height: 10),
                const Text('Gesamtproduktion im März', style: TextStyle(color: Colors.greenAccent, fontSize: 14)),
              ],
            ),
          ),

          const SizedBox(height: 30),

          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: const Color(0xFF2D2D2D), borderRadius: BorderRadius.circular(15)),
                  child: Column(
                    children: [
                      const Icon(Icons.cloud_off, color: Colors.grey, size: 40),
                      const SizedBox(height: 10),
                      // co2 річ
                      Text('${co2Saved.toStringAsFixed(1)} kg', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
                      const Text('CO₂ gespart', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: const Color(0xFF2D2D2D), borderRadius: BorderRadius.circular(15)),
                  child: Column(
                    children : [
                      const Icon(Icons.park, color: Colors.green, size: 40),
                      const SizedBox(height: 10),
                      // значення дерев
                      Text('$treesSaved', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
                      const Text('Bäume gerettet', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

// Профіль так
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20.0),
      children: [
        const Text('Dein Profil 👤', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
        const SizedBox(height: 30),
        
        // тарифік
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: const Color(0xFF2D2D2D), borderRadius: BorderRadius.circular(15)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children : [
              const Text('Aktueller Tarif', style: TextStyle(color: Colors.grey, fontSize: 14)),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children : const [
                  Text('Green Basic', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
                  Text('39,90 €', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.greenAccent)),
                ],
              ),
              const SizedBox(height: 10),
              const Text('Nächste Abbuchung: 01. April 2026', style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),

        const SizedBox(height: 30),
        const Text('Tarif Upgrades', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 15),

        Container(
          margin: const EdgeInsets.only(bottom: 15),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A1A),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.green, width: 2),
          ),
          child : Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children : [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Green Premium', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 5),
                  Text('Inkl. Kurse und Sauna', style: TextStyle(color: Colors.grey, fontSize: 13)),
                ],
              ),
              Column(
                children: [
                  const Text('64,90 €', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.greenAccent)),
                  const SizedBox(height: 5),
                  ElevatedButton( onPressed: () {},
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    child : const Text('Aktualisieren'),
                  )
                ],
              )
            ],
          ),
        ),

        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A1A),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.grey.shade700, width: 1),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Tarif Flex', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 5),
                  Text('Monatlich kündbar', style: TextStyle(color: Colors.grey, fontSize: 13)),
                ],
              ),
              Column(
                children : [
                  const Text('74,90 €', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  ElevatedButton( onPressed: () {},
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.grey.shade800),
                    child: const Text('Wechseln'),
                  )
                ],
              )
            ],
          ),
        ),
      ],
    );
  }
}