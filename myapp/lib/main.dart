import 'package:flutter/material.dart';

void main() {
  runApp(const MedicoApp());
}

class MedicoApp extends StatefulWidget {
  const MedicoApp({super.key});

  @override
  State<MedicoApp> createState() => _MedicoAppState();
}

class _MedicoAppState extends State<MedicoApp> {
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MedicoCare',
      theme: darkMode ? ThemeData.dark() : ThemeData(primarySwatch: Colors.teal),
      home: LoginPage(
        toggleTheme: () => setState(() => darkMode = !darkMode),
      ),
    );
  }
}

/* ================= LOGIN ================= */
class LoginPage extends StatelessWidget {
  final VoidCallback toggleTheme;
  const LoginPage({super.key, required this.toggleTheme});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Login"),
        actions: [
          IconButton(
            icon: const Icon(Icons.dark_mode),
            onPressed: toggleTheme,
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const TextField(decoration: InputDecoration(labelText: "Email")),
            const TextField(
              decoration: InputDecoration(labelText: "Password"),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const MainPage()),
                );
              },
              child: const Text("Login"),
            ),
          ],
        ),
      ),
    );
  }
}

/* ================= MAIN APP ================= */
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int index = 0;

  final pages = const [
    HomePage(),
    EquipmentPage(),
    MedicinePage(),
    PaymentPage(),
    AdminDashboard(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("MedicoCare")),
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: "Home"),
          NavigationDestination(icon: Icon(Icons.medical_services), label: "Equipment"),
          NavigationDestination(icon: Icon(Icons.local_pharmacy), label: "Medicines"),
          NavigationDestination(icon: Icon(Icons.payment), label: "Payment"),
          NavigationDestination(icon: Icon(Icons.admin_panel_settings), label: "Admin"),
        ],
      ),
    );
  }
}

/* ================= HOME ================= */
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final sliderImages = [
      'assets/slider1.jpg',
      'assets/slider2.jpg',
      'assets/slider3.jpg',
    ];

    return Column(
      children: [
        SizedBox(
          height: 220,
          child: PageView.builder(
            itemCount: sliderImages.length,
            itemBuilder: (_, i) =>
                Image.asset(sliderImages[i], fit: BoxFit.cover),
          ),
        ),
        const Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            "Trusted Medical Equipment & Medicines",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

/* ================= EQUIPMENT ================= */
class EquipmentPage extends StatefulWidget {
  const EquipmentPage({super.key});

  @override
  State<EquipmentPage> createState() => _EquipmentPageState();
}

class _EquipmentPageState extends State<EquipmentPage> {
  String search = '';

  final equipment = [
    {'name': 'Blood Pressure Monitor', 'img': 'assets/bp.jpg'},
    {'name': 'ECG Machine', 'img': 'assets/ecg.jpg'},
    {'name': 'Oxygen Cylinder', 'img': 'assets/oxygen.jpg'},
    {'name': 'Wheel Chair', 'img': 'assets/wheelchair.jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = equipment
        .where((e) => e['name']!.toLowerCase().contains(search.toLowerCase()))
        .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Search equipment',
            ),
            onChanged: (v) => setState(() => search = v),
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
            itemCount: filtered.length,
            itemBuilder: (_, i) => Card(
              child: Column(
                children: [
                  Expanded(child: Image.asset(filtered[i]['img']!, fit: BoxFit.cover)),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(filtered[i]['name']!,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/* ================= MEDICINE ================= */
class MedicinePage extends StatelessWidget {
  const MedicinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text("Medicine Store (Search & Filter Active)"),
    );
  }
}

/* ================= PAYMENT ================= */
class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        ListTile(title: Text("JazzCash"), trailing: Text("Demo")),
        ListTile(title: Text("EasyPaisa"), trailing: Text("Demo")),
      ],
    );
  }
}

/* ================= ADMIN ================= */
class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        ListTile(title: Text("Orders"), trailing: Text("120")),
        ListTile(title: Text("Revenue"), trailing: Text("PKR 150,000")),
      ],
    );
  }
}
