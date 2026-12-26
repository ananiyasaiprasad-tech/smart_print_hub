
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

class ShopMapScreen extends StatefulWidget {
  const ShopMapScreen({super.key});

  @override
  State<ShopMapScreen> createState() => _ShopMapScreenState();
}

class _ShopMapScreenState extends State<ShopMapScreen> {
  final LatLng defaultLocation = const LatLng(13.0827, 80.2707);

  final Distance distanceCalculator = const Distance();

  List<dynamic> shops = [];
  LatLng? customerLocation;
  Map<String, dynamic>? selectedShop;

  bool isLoading = true;
  String? errorMessage;
  String? locationMessage;

  @override
  void initState() {
    super.initState();
    fetchShops();
    getCustomerLocation();
  }

  // CALCULATE DISTANCE
  double? getShopDistance() {
    if (customerLocation == null || selectedShop == null) {
      return null;
    }

    final shopLatitude =
        (selectedShop!['latitude'] as num).toDouble();

    final shopLongitude =
        (selectedShop!['longitude'] as num).toDouble();

    final shopLocation = LatLng(
      shopLatitude,
      shopLongitude,
    );

    final distanceInMeters = distanceCalculator.as(
      LengthUnit.Meter,
      customerLocation!,
      shopLocation,
    );

    return distanceInMeters / 1000;
  }

  // OPEN DIRECTIONS
  Future<void> openDirections() async {
    if (customerLocation == null || selectedShop == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Customer location is not available'),
        ),
      );
      return;
    }

    final shopLatitude =
        (selectedShop!['latitude'] as num).toDouble();

    final shopLongitude =
        (selectedShop!['longitude'] as num).toDouble();

    final url = Uri.parse(
      'https://www.openstreetmap.org/directions?'
      'engine=fossgis_osrm_car&route='
      '${customerLocation!.latitude},${customerLocation!.longitude};'
      '$shopLatitude,$shopLongitude',
    );

    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    )) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not open directions'),
        ),
      );
    }
  }

  // FETCH PRINT SHOPS
  Future<void> fetchShops() async {
    try {
      final response = await http.get(
        Uri.parse('http://localhost:5000/api/shops'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (!mounted) return;

        setState(() {
          shops = List<dynamic>.from(data).where((shop) {
            return shop['latitude'] is num &&
                shop['longitude'] is num;
          }).toList();

          isLoading = false;

          if (shops.isEmpty) {
            errorMessage =
                'No shops with location coordinates found.';
          }
        });
      } else {
        if (!mounted) return;

        setState(() {
          errorMessage = 'Unable to load printing shops.';
          isLoading = false;
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Cannot connect to backend server.';
        isLoading = false;
      });
    }
  }

  // GET CUSTOMER LOCATION
  Future<void> getCustomerLocation() async {
    try {
      bool serviceEnabled =
          await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        if (!mounted) return;

        setState(() {
          locationMessage = 'Location services are disabled.';
        });
        return;
      }

      LocationPermission permission =
          await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        if (!mounted) return;

        setState(() {
          locationMessage = 'Location permission not granted.';
        });
        return;
      }

      final position = await Geolocator.getCurrentPosition();

      if (!mounted) return;

      setState(() {
        customerLocation = LatLng(
          position.latitude,
          position.longitude,
        );

        locationMessage = null;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        locationMessage = 'Unable to get current location.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final mapCenter = customerLocation ?? defaultLocation;

    final markers = <Marker>[
      ...shops.map((shopData) {
        final shop = Map<String, dynamic>.from(shopData);

        return Marker(
          point: LatLng(
            (shop['latitude'] as num).toDouble(),
            (shop['longitude'] as num).toDouble(),
          ),
          width: 55,
          height: 65,
          child: GestureDetector(
            onTap: () {
              setState(() {
                selectedShop = shop;
              });
            },
            child: const Icon(
              Icons.location_on,
              color: Colors.red,
              size: 45,
            ),
          ),
        );
      }),

      if (customerLocation != null)
        Marker(
          point: customerLocation!,
          width: 45,
          height: 45,
          child: const Icon(
            Icons.my_location,
            color: Colors.blue,
            size: 30,
          ),
        ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EE),

      appBar: AppBar(
        title: const Text(
          'Nearby Print Shops',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: getCustomerLocation,
            icon: const Icon(Icons.my_location),
            tooltip: 'Get my location',
          ),
        ],
      ),

      body: Column(
        children: [
          Expanded(
            child: isLoading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : errorMessage != null
                    ? Center(
                        child: Text(
                          errorMessage!,
                          textAlign: TextAlign.center,
                        ),
                      )
                    : FlutterMap(
                        options: MapOptions(
                          initialCenter: mapCenter,
                          initialZoom: 14,
                        ),
                        children: [
                          TileLayer(
                            urlTemplate:
                                'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                            userAgentPackageName:
                                'com.smartprinthub.app',
                          ),
                          MarkerLayer(markers: markers),
                          RichAttributionWidget(
                            attributions: [
                              TextSourceAttribution(
                                'OpenStreetMap contributors',
                                onTap: () {},
                              ),
                            ],
                          ),
                        ],
                      ),
          ),

          if (locationMessage != null)
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                locationMessage!,
                style: const TextStyle(
                  color: Colors.orange,
                ),
              ),
            ),

          // SELECTED SHOP DETAILS
          if (selectedShop != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    selectedShop!['name']?.toString() ??
                        'Printing Shop',
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text('Selected printing shop'),

                  const SizedBox(height: 12),

                  // DISTANCE DISPLAY
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        color: Colors.blue,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        getShopDistance() == null
                            ? 'Distance unavailable'
                            : 'Distance: ${getShopDistance()!.toStringAsFixed(2)} km',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  // DIRECTIONS BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: openDirections,
                      icon: const Icon(Icons.directions),
                      label: const Text('Get Directions'),
                    ),
                  ),

                  TextButton(
                    onPressed: () {
                      setState(() {
                        selectedShop = null;
                      });
                    },
                    child: const Text('Close'),
                  ),
                ],
              ),
            ),

          if (!isLoading && errorMessage == null)
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                '${shops.length} printing shops displayed on map',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
