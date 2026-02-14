import 'package:flutter/material.dart';
import '../controller/dbhelper.dart';
import '../models/locations.dart';
import 'map_page.dart';

class SavedAddressesPage extends StatefulWidget {
  const SavedAddressesPage({super.key});

  @override
  State<SavedAddressesPage> createState() => _SavedAddressesPageState();
}

class _SavedAddressesPageState extends State<SavedAddressesPage> {
  List<AddressModel> addresses = [];

  @override
  void initState() {
    super.initState();
    loadAddresses();
  }

  Future<void> loadAddresses() async {
    addresses = await DBHelper().getAddresses();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("العناوين المحفوظة")),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const MapPage()),
        ),
        child: const Icon(Icons.add_location),
      ),
      body: addresses.isEmpty
          ? const Center(child: Text("لا يوجد عناوين محفوظة"))
          : ListView.builder(
              itemCount: addresses.length,
              itemBuilder: (context, index) {
                final item = addresses[index];

                return Card(
                  child: ListTile(
                    title: Text(item.address),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Lat: ${item.lat}  |  Lng: ${item.lng}"),
                        Text("Added at: ${item.createdAt}"),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
