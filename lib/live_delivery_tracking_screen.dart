
import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:http/http.dart' as http;

class LiveDeliveryTrackingScreen extends StatefulWidget {
  final String orderId;

  const LiveDeliveryTrackingScreen({
    super.key,
    required this.orderId,
  });

  @override
  State<LiveDeliveryTrackingScreen> createState() =>
      _LiveDeliveryTrackingScreenState();
}

class _LiveDeliveryTrackingScreenState
    extends State<LiveDeliveryTrackingScreen> {

  final MapController mapController = MapController();

  Timer? locationTimer;

  LatLng? partnerLocation;

  String deliveryStatus = 'Waiting for location';
  String message = 'Waiting for delivery partner location...';

  bool isLoading = true;
  bool locationAvailable = false;

  @override
  void initState() {
    super.initState();

    fetchDeliveryLocation();

    locationTimer = Timer.periodic(
      const Duration(seconds: 5),
      (_) => fetchDeliveryLocation(),
    );
  }

  @override
  void dispose() {
    locationTimer?.cancel();
    mapController.dispose();
    super.dispose();
  }

  Future<void> fetchDeliveryLocation() async {
    try {
      final response = await http.get(
        Uri.parse(
          'http://localhost:5000/api/orders/${widget.orderId}/delivery-location',
        ),
      );

      if (!mounted) return;

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data['locationAvailable'] == true) {
          final newLocation = LatLng(
            (data['latitude'] as num).toDouble(),
            (data['longitude'] as num).toDouble(),
          );

          final newStatus =
              data['deliveryStatus']?.toString() ?? 'Picked Up';

          setState(() {
            partnerLocation = newLocation;
            deliveryStatus = newStatus;
            locationAvailable = true;
            isLoading = false;
            message = 'Delivery partner location updated';
          });

          mapController.move(newLocation, 16);

          if (newStatus.toLowerCase() == 'delivered') {
            locationTimer?.cancel();
          }
        } else {
          setState(() {
            isLoading = false;
            locationAvailable = false;
            deliveryStatus = 'Waiting for location';
            message = 'Waiting for delivery partner location...';
          });
        }
      } else {
        setState(() {
          isLoading = false;
          message = 'Unable to fetch delivery location';
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        message = 'Connection error. Please try again.';
      });

      debugPrint('Tracking error: $e');
    }
  }

  Color getStatusColor() {
    switch (deliveryStatus.toLowerCase()) {
      case 'picked up':
        return Colors.blue;
      case 'delivered':
        return Colors.green;
      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    const LatLng defaultLocation = LatLng(13.0827, 80.2707);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EE),

      appBar: AppBar(
        title: const Text(
          'Live Delivery Tracking',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.white,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Delivery Status',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Icon(
                      Icons.local_shipping,
                      color: getStatusColor(),
                      size: 25,
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: Text(
                        deliveryStatus,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: getStatusColor(),
                        ),
                      ),
                    ),

                    IconButton(
                      onPressed: fetchDeliveryLocation,
                      icon: const Icon(
                        Icons.refresh,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),

                Text(
                  message,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: Stack(
              children: [
                FlutterMap(
                  mapController: mapController,

                  options: MapOptions(
                    initialCenter:
                        partnerLocation ?? defaultLocation,
                    initialZoom: 13,
                  ),

                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.smartprinthub.app',
                    ),

                    if (partnerLocation != null)
                      MarkerLayer(
                        markers: [
                          Marker(
                            point: partnerLocation!,
                            width: 65,
                            height: 65,
                            child: const Icon(
                              Icons.delivery_dining,
                              color: Colors.red,
                              size: 45,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),

                if (!locationAvailable && isLoading)
                  const Center(
                    child: CircularProgressIndicator(),
                  ),

                if (!locationAvailable && !isLoading)
                  Positioned(
                    left: 20,
                    right: 20,
                    bottom: 20,
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: Text(
                          message,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.white,

            child: Row(
              children: [
                const Icon(
                  Icons.location_on,
                  color: Colors.red,
                  size: 30,
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Text(
                    locationAvailable
                        ? 'Delivery partner location is being tracked.'
                        : 'The delivery partner location will appear here after pickup.',
                    style: const TextStyle(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
