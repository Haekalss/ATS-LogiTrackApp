// Halaman Detail Pengiriman
import 'package:flutter/material.dart';
import '../models/delivery_task.dart';
import '../services/api_service.dart';

class DeliveryDetailScreen extends StatefulWidget {
  final DeliveryTask delivery;

  const DeliveryDetailScreen({
    Key? key,
    required this.delivery,
  }) : super(key: key);

  @override
  State<DeliveryDetailScreen> createState() => _DeliveryDetailScreenState();
}

class _DeliveryDetailScreenState extends State<DeliveryDetailScreen> {
  final ApiService _apiService = ApiService();
  late bool _isDelivered;
  bool _isUpdating = false;

  @override
  void initState() {
    super.initState();
    _isDelivered = widget.delivery.isDelivered;
  }

  Future<void> _updateStatus() async {
    setState(() {
      _isUpdating = true;
    });

    try {
      final success = await _apiService.updateDeliveryStatus(
        widget.delivery.id,
        !_isDelivered,
      );

      if (!mounted) return;

      if (success) {
        setState(() {
          _isDelivered = !_isDelivered;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Status berhasil diperbarui'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isUpdating = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Pengiriman'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              color: _isDelivered ? Colors.green : Colors.blue,
              child: Column(
                children: [
                  Icon(
                    _isDelivered ? Icons.check_circle : Icons.local_shipping,
                    size: 64,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _isDelivered ? 'SELESAI' : 'DALAM PROSES',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            // Detail Information
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDetailRow(
                    'ID Pengiriman',
                    widget.delivery.id.toString(),
                    Icons.tag,
                  ),
                  const Divider(height: 32),
                  _buildDetailRow(
                    'Nomor Resi',
                    widget.delivery.resi,
                    Icons.receipt,
                  ),
                  const Divider(height: 32),
                  _buildDetailRow(
                    'Penerima',
                    widget.delivery.penerima,
                    Icons.person,
                  ),
                  const Divider(height: 32),
                  _buildDetailRow(
                    'Status',
                    _isDelivered ? 'Sudah Diterima' : 'Sedang Dikirim',
                    Icons.info,
                  ),
                  const SizedBox(height: 32),

                  // Action Button
                  if (!_isDelivered)
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: _isUpdating ? null : _updateStatus,
                        icon: _isUpdating
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.check_circle),
                        label: const Text(
                          'Tandai Selesai',
                          style: TextStyle(fontSize: 16),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, IconData icon) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.blue, size: 24),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
