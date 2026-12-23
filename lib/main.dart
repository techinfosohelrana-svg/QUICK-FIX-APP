import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const QuickFixApp());
}

class QuickFixApp extends StatelessWidget {
  const QuickFixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'QUICK FIX',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final username = TextEditingController();
  final password = TextEditingController();

  void login() {
    if (username.text.isEmpty || password.text.isEmpty) return;

    bool admin = username.text == 'admin' &&
        password.text == 'CHANGE-ME';

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => HomePage(isAdmin: admin),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('QUICK FIX ENGINEERING')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.engineering, size: 80),
            const Text('Maintenance Management'),
            const SizedBox(height: 20),
            TextField(
              controller: username,
              decoration: const InputDecoration(
                labelText: 'Username',
              ),
            ),
            TextField(
              controller: password,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: login,
              child: const Text('LOGIN'),
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  final bool isAdmin;

  const HomePage({super.key, required this.isAdmin});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final report = TextEditingController();
  List<String> reports = [];

  @override
  void initState() {
    super.initState();
    loadReports();
  }

  Future<void> loadReports() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      reports = prefs.getStringList('reports') ?? [];
    });
  }

  Future<void> saveReport() async {
    if (report.text.trim().isEmpty) return;

    final prefs = await SharedPreferences.getInstance();
    reports.add(report.text.trim());

    await prefs.setStringList('reports', reports);

    report.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isAdmin
            ? 'QUICK FIX ADMIN'
            : 'QUICK FIX TEAM'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Maintenance Report',
            style: TextStyle(fontSize: 22),
          ),
          TextField(
            controller: report,
            maxLines: 4,
            decoration: const InputDecoration(
              hintText: 'কাজের বিবরণ লিখুন',
              border: OutlineInputBorder(),
            ),
          ),
          ElevatedButton(
            onPressed: saveReport,
            child: const Text('SAVE REPORT'),
          ),
          const Divider(),
          const Text('Saved Reports'),
          ...reports.map((item) => ListTile(
                leading: const Icon(Icons.build),
                title: Text(item),
              )),
        ],
      ),
    );
  }
}