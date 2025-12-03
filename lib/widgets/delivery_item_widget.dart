import 'package:flutter/material.dart';

class DeliveryItemWidget extends StatelessWidget {
  final String nomorResi;
  final String tujuanPengiriman;
  final String status;

  const DeliveryItemWidget({
    Key? key,
    required this.nomorResi,
    required this.tujuanPengiriman,
    this.status = 'Proses',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        // Leading: Icon paket
        leading: const Icon(
          Icons.local_shipping,
          color: Colors.orange,
          size: 40,
        ),
        // Title: Nomor Resi
        title: Text(
          nomorResi,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        // Subtitle: Tujuan Pengiriman
        subtitle: Text(
          tujuanPengiriman,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.grey,
          ),
        ),
        // Trailing: Status pengiriman
        trailing: Text(
          status,
          style: const TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
