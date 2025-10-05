import 'package:flutter/material.dart';
import 'package:flutter_dash/flutter_dash.dart';
import 'package:fence_ctrl/services/blynk_service.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final BlynkService blynk = BlynkService(token: 'YOUR_BLYNK_AUTH_TOKEN'); // Connects to blynk_service.dart

  bool isAuto = true;
  bool isFence = false;
  bool isBuzzer = false;

  @override

void initState() { // Function to load initial states of virtual switches
    super.initState();
    _loadInitialAutoState();
  }

    Future<void> _loadInitialAutoState() async { // Function to load initial state of fence mode (auto/manual)
    try {
      bool value = await blynk.readPin('V0');
      setState(() {
        isAuto = value;
      });
    } catch (e) {
      print(e);
    }
  }

  void _onAutoChanged(bool value) { // Function to change state of fence mode (auto/manual)
    setState(() {
      isAuto = value;
    });
    blynk.updatePin('V0', value);
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue[50],
      appBar: AppBar(
        title: const Text('FenceCtrl'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/profile');
              },
              child: CircleAvatar(
                radius: 20, // size of the circle
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.person,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ),
        ],
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.inversePrimary,
              ),
              child: const Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.dashboard),
              title: const Text('Dashboard'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(title: const Text('Menu')),
            ListTile(
              leading: const Icon(Icons.list_alt),
              title: const Text('Active Logs'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.menu_book_rounded),
              title: const Text('User Manual'),
              onTap: () {
                Navigator.pushNamed(context, '/usermanual');
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () {
                Navigator.pushReplacementNamed(context, '/');
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: Column(
            children: [
              _buildStatusCard(),
              const SizedBox(height: 5),
              _buildOperationModeCard(),
              const SizedBox(height: 5),
              Expanded(child: _buildGrid()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusCard() {
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Text(
              'System Status',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 10),
          Dash(
            direction: Axis.horizontal,
            length: 300,
            dashLength: 6,
            dashColor: Colors.grey,
          ),
          const SizedBox(height: 10),
          _buildStatusRow('FENCE STATE :', 'Activity', boldValue: true),
          _buildStatusRow('LAST ON :', 'date and time'),
          _buildStatusRow('FENCE ON COUNT :', '#'),
        ],
      ),
    );
  }

  Widget _buildOperationModeCard() {
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Operation Mode',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  isAuto ? 'Automatic' : 'Manual',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isAuto ? Colors.lightBlue : Colors.grey,
                  ),
                ),
                const SizedBox(width: 8),
                Switch(
                  value: isAuto,
                  onChanged: _onAutoChanged,      
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGrid() {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 5,
      mainAxisSpacing: 5,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        _buildControlCard(
          'Electric Fence',
          isFence,
          isAuto
              ? null
              : (value) {
                setState(() {
                  isFence = value;
                });
              },
        ),
        _buildControlCard(
          'Buzzer',
          isBuzzer,
          isAuto
              ? null
              : (value) {
                setState(() {
                  isBuzzer = value;
                });
              },
        ),
        _buildValueCard('Total On Time', '# s'),
        _buildValueCard('Total On Voltage', '# V'),
      ],
    );
  }

  Widget _buildControlCard(
    String label,
    bool condition,
    ValueChanged<bool>? onChanged, // Allow null
  ) {
    final isEnabled = onChanged != null;

    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                condition ? 'ON' : 'OFF',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color:
                      isEnabled
                          ? (condition ? Colors.green : Colors.grey)
                          : Colors.grey.shade400,
                ),
              ),
              const SizedBox(width: 8),
              Switch(
                value: condition,
                onChanged: onChanged,
                activeColor: isEnabled ? Colors.green : Colors.grey.shade400,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildValueCard(String title, String value) {
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(value, style: const TextStyle(fontSize: 18)),
        ],
      ),
    );
  }

  Widget _buildStatusRow(String label, String value, {bool boldValue = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 3),
      child: Row(
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: boldValue ? FontWeight.bold : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard({required Widget child}) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        color: Colors.white,
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(padding: const EdgeInsets.all(15), child: child),
      ),
    );
  }
}
