import 'package:flutter/material.dart';

import '../models/locations.dart';
import '../controller/dbhelper.dart';
import 'saved_addresses_page.dart';

class AddressPage extends StatelessWidget {
  final double lat;
  final double lng;
  final String address;

  const AddressPage({
    super.key,
    required this.lat,
    required this.lng,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("تفاصيل الموقع")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "العنوان المختار:",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(address, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 30),
            const Text(
              "الإحداثيات:",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text("Latitude: $lat"),
            Text("Longitude: $lng"),
            const Spacer(),
            ElevatedButton(
              onPressed: () async {
                String now = DateTime.now().toString().substring(0, 16);
                AddressModel newAddress = AddressModel(
                  address: address,
                  lat: lat,
                  lng: lng,
                  createdAt: now,
                );

                await DBHelper().insertAddress(newAddress);

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const SavedAddressesPage()),
                );
              },
              child: const Text("حفظ العنوان"),
            ),
          ],
        ),
      ),
    );
  }
}
