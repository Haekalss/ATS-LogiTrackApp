// Mock API Service untuk simulasi data pengiriman
import 'dart:convert';
import '../models/delivery_task.dart';

class ApiService {
  // Simulasi delay network
  Future<void> _delay() async {
    await Future.delayed(const Duration(seconds: 2));
  }

  // Mock data JSON
  final String mockJsonData = '''
  [
    {
      "id": 101,
      "resi": "LOG-8821",
      "penerima": "Budi Santoso",
      "is_delivered": false
    },
    {
      "id": 102,
      "resi": "LOG-8822",
      "penerima": "Siti Nurhaliza",
      "is_delivered": true
    },
    {
      "id": 103,
      "resi": "LOG-8823",
      "penerima": "Ahmad Wijaya",
      "is_delivered": false
    },
    {
      "id": 104,
      "resi": "LOG-8824",
      "penerima": "Dewi Lestari",
      "is_delivered": false
    },
    {
      "id": 105,
      "resi": "LOG-8825",
      "penerima": "Eko Prasetyo",
      "is_delivered": true
    }
  ]
  ''';

  // Method untuk fetch data dari mock API
  Future<List<DeliveryTask>> fetchDeliveryTasks() async {
    // Simulasi network delay
    await _delay();

    // Parse JSON data
    final List<dynamic> jsonList = json.decode(mockJsonData);
    
    // Convert ke List<DeliveryTask>
    return jsonList.map((json) => DeliveryTask.fromJson(json)).toList();
  }

  // Method untuk login (mock)
  Future<bool> login(String username, String password) async {
    await _delay();
    
    // Mock login: accept any username/password with length >= 6
    if (username.isNotEmpty && password.length >= 6) {
      return true;
    }
    return false;
  }

  // Method untuk update status pengiriman (mock)
  Future<bool> updateDeliveryStatus(int id, bool isDelivered) async {
    await _delay();
    // Mock success
    return true;
  }
}
