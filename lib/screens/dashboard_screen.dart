import 'package:flutter/material.dart';
import '../models/delivery_task.dart';
import '../services/api_service.dart';
import 'delivery_detail_screen.dart';
import 'login_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<DeliveryTask>> _deliveryTasksFuture;

  @override
  void initState() {
    super.initState();
    _loadDeliveryTasks();
  }

  void _loadDeliveryTasks() {
    setState(() {
      _deliveryTasksFuture = _apiService.fetchDeliveryTasks();
    });
  }

  void _logout() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Pengiriman'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadDeliveryTasks,
            tooltip: 'Refresh',
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Column(
        children: [
          // Header Info
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.blue.shade50,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Daftar Tugas Pengiriman',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Klik item untuk melihat detail',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          // List Pengiriman menggunakan FutureBuilder (Implementasi Soal 4)
          Expanded(
            child: FutureBuilder<List<DeliveryTask>>(
              future: _deliveryTasksFuture,
              builder: (context, snapshot) {
                // KONDISI 1: ConnectionState.waiting
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 16),
                        Text('Memuat data pengiriman...'),
                      ],
                    ),
                  );
                }

                // KONDISI 2: snapshot.hasError
                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 64,
                          color: Colors.red,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Error: ${snapshot.error}',
                          style: const TextStyle(color: Colors.red),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: _loadDeliveryTasks,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Coba Lagi'),
                        ),
                      ],
                    ),
                  );
                }

                // KONDISI 3: snapshot.hasData
                if (snapshot.hasData) {
                  final deliveries = snapshot.data!;
                  
                  if (deliveries.isEmpty) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.inbox,
                            size: 64,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 16),
                          Text('Tidak ada data pengiriman'),
                        ],
                      ),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () async {
                      _loadDeliveryTasks();
                      await _deliveryTasksFuture;
                    },
                    child: ListView.builder(
                      itemCount: deliveries.length,
                      padding: const EdgeInsets.only(bottom: 16),
                      itemBuilder: (context, index) {
                        final delivery = deliveries[index];
                        return _buildDeliveryItem(delivery);
                      },
                    ),
                  );
                }

                // Default
                return const Center(
                  child: Text('Tidak ada data'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryItem(DeliveryTask delivery) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        // Leading: Icon paket (Implementasi Soal 1)
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: delivery.isDelivered ? Colors.green.shade50 : Colors.orange.shade50,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            Icons.local_shipping,
            color: delivery.isDelivered ? Colors.green : Colors.orange,
            size: 32,
          ),
        ),
        // Title: Nomor Resi
        title: Text(
          delivery.resi,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        // Subtitle: Penerima
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.person, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(delivery.penerima),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.tag, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text('ID: ${delivery.id}'),
              ],
            ),
          ],
        ),
        // Trailing: Status pengiriman
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: delivery.isDelivered ? Colors.green : Colors.blue,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            delivery.isDelivered ? 'Selesai' : 'Proses',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
        onTap: () {
          // Navigasi ke detail
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DeliveryDetailScreen(delivery: delivery),
            ),
          );
        },
      ),
    );
  }
}
