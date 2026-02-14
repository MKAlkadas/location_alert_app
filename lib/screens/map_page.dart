import 'package:flutter/material.dart';
import 'package:location_picker_flutter_map/location_picker_flutter_map.dart';
import 'address_map.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  PickedData? pickedLocation;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("اختر موقعك")),
      body: FlutterLocationPicker(
        initZoom: 11,
        minZoomLevel: 5,
        maxZoomLevel: 17,
        trackMyPosition: true,
        mapLanguage: 'ar',

        // كلما حرّك المستخدم الخريطة
        onChanged: (pickedData) {
          pickedLocation = pickedData;
        },

        // زر التأكيد
        onPicked: (pickedData) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddressPage(
                lat: pickedData.latLong.latitude,
                lng: pickedData.latLong.longitude,
                address: pickedData.address,
              ),
            ),
          );
        },
        userAgent: 'MyApp/1.0.0 (contact@mycompany.com)',
      ),
    );
  }
}
