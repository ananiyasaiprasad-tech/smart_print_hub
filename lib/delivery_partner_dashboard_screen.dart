
import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';

class DeliveryPartnerDashboardScreen extends StatefulWidget {
  final String token;
  final String partnerName;

  const DeliveryPartnerDashboardScreen({
    super.key,
    required this.token,
    required this.partnerName,
  });

  @override
  State<DeliveryPartnerDashboardScreen> createState() =>
      _DeliveryPartnerDashboardScreenState();
}

class _DeliveryPartnerDashboardScreenState
    extends State<DeliveryPartnerDashboardScreen> {

  List<dynamic> deliveryRequests = [];
  bool isLoading = true;
  String? updatingOrderId;

  Timer? locationTimer;
  bool isSendingLocation = false;

  @override
  void initState() {
    super.initState();
    fetchDeliveryRequests();
  }

  @override
  void dispose() {
    locationTimer?.cancel();
    super.dispose();
  }

  Future<void> fetchDeliveryRequests() async {
    try {
      final response = await http.get(
        Uri.parse(
          'http://localhost:5000/api/delivery-partner/requests',
        ),
        headers: {
          'Authorization': 'Bearer ${widget.token}',
        },
      );

      if (!mounted) return;

      if (response.statusCode == 200) {
        setState(() {
          deliveryRequests = jsonDecode(response.body);
          isLoading = false;
        });

        syncLocationTracking();
      } else {
        setState(() {
          isLoading = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Unable to load delivery requests'),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Connection error: $e'),
        ),
      );
    }
  }

  void syncLocationTracking() {
    final hasActiveDelivery = deliveryRequests.any(
      (order) => order['deliveryStatus'] == 'Picked Up',
    );

    if (hasActiveDelivery) {
      locationTimer ??= Timer.periodic(
        const Duration(seconds: 5),
        (_) => updateActiveDeliveryLocations(),
      );

      updateActiveDeliveryLocations();
    } else {
      locationTimer?.cancel();
      locationTimer = null;
    }
  }

  Future<void> updateActiveDeliveryLocations() async {
    if (isSendingLocation) return;

    final activeOrders = deliveryRequests.where(
      (order) => order['deliveryStatus'] == 'Picked Up',
    ).toList();

    if (activeOrders.isEmpty) {
      locationTimer?.cancel();
      locationTimer = null;
      return;
    }

    isSendingLocation = true;

    try {
      bool serviceEnabled =
          await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) return;

      LocationPermission permission =
          await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      for (final order in activeOrders) {
        final orderId = order['_id'].toString();

        await http.put(
          Uri.parse(
            'http://localhost:5000/api/delivery-partner/location/$orderId',
          ),
          headers: {
            'Authorization': 'Bearer ${widget.token}',
            'Content-Type': 'application/json',
          },
          body: jsonEncode({
            'latitude': position.latitude,
            'longitude': position.longitude,
          }),
        );
      }
    } catch (e) {
      debugPrint('Location update error: $e');
    } finally {
      isSendingLocation = false;
    }
  }

  Future<void> updateDeliveryStatus(
    String orderId,
    String action,
    String successMessage,
  ) async {
    if (updatingOrderId != null) return;

    setState(() {
      updatingOrderId = orderId;
    });

    try {
      final response = await http.put(
        Uri.parse(
          'http://localhost:5000/api/delivery-partner/$action/$orderId',
        ),
        headers: {
          'Authorization': 'Bearer ${widget.token}',
          'Content-Type': 'application/json',
        },
      );

      if (!mounted) return;

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(successMessage),
            backgroundColor: Colors.green,
          ),
        );

        await fetchDeliveryRequests();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Unable to update status: ${response.body}',
            ),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Connection error: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          updatingOrderId = null;
        });
      }
    }
  }

  Future<void> acceptDelivery(String orderId) async {
    await updateDeliveryStatus(
      orderId,
      'accept',
      'Delivery request accepted!',
    );
  }

  Future<void> markPickedUp(String orderId) async {
    await updateDeliveryStatus(
      orderId,
      'pickup',
      'Documents picked up! Live tracking started.',
    );
  }

  Future<void> markDelivered(String orderId) async {
    await updateDeliveryStatus(
      orderId,
      'deliver',
      'Order delivered successfully!',
    );
  }

  Widget _statusButton({
    required String orderId,
    required String label,
    required VoidCallback onPressed,
    required Color color,
    required IconData icon,
  }) {
    final bool isUpdating = updatingOrderId == orderId;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: updatingOrderId != null ? null : onPressed,
        icon: isUpdating
            ? const SizedBox(
                height: 18,
                width: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Icon(icon),
        label: Text(isUpdating ? 'Updating...' : label),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 13),
        ),
      ),
    );
  }

  Widget _buildActionButton(
    String orderId,
    String status,
  ) {
    switch (status) {
      case 'Requested':
        return _statusButton(
          orderId: orderId,
          label: 'Accept Delivery',
          onPressed: () => acceptDelivery(orderId),
          color: Colors.blue,
          icon: Icons.check_circle_outline,
        );

      case 'Accepted':
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.orange.shade50,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Text(
            'Waiting for the shop to hand over documents.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.orange,
              fontWeight: FontWeight.bold,
            ),
          ),
        );

      case 'Handed Over':
        return _statusButton(
          orderId: orderId,
          label: 'Mark as Picked Up',
          onPressed: () => markPickedUp(orderId),
          color: Colors.blue,
          icon: Icons.inventory_2,
        );

      case 'Picked Up':
        return Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.location_on,
                    color: Colors.blue,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Live location tracking is active',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            _statusButton(
              orderId: orderId,
              label: 'Mark as Delivered',
              onPressed: () => markDelivered(orderId),
              color: Colors.green,
              icon: Icons.delivery_dining,
            ),
          ],
        );

      case 'Delivered':
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.check_circle,
                color: Colors.green,
              ),
              SizedBox(width: 8),
              Text(
                'Delivery Completed',
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );

      default:
        return const Text('Unknown delivery status');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EE),
      appBar: AppBar(
        title: const Text(
          'Delivery Dashboard',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: RefreshIndicator(
        onRefresh: fetchDeliveryRequests,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Welcome, ${widget.partnerName}!',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Manage your delivery requests here.',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 25),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.delivery_dining,
                    color: Colors.white,
                    size: 45,
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Delivery Requests',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          '${deliveryRequests.length}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'My Delivery Orders',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            if (isLoading)
              const Center(
                child: CircularProgressIndicator(),
              )
            else if (deliveryRequests.isEmpty)
              const Padding(
                padding: EdgeInsets.all(25),
                child: Column(
                  children: [
                    Icon(
                      Icons.inbox_outlined,
                      size: 55,
                      color: Colors.grey,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'No delivery requests available',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              )
            else
              ...deliveryRequests.map((order) {
                final String orderId =
                    order['_id'].toString();

                final String status =
                    order['deliveryStatus']?.toString() ??
                    'Requested';

                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Order ID: $orderId',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        const Divider(height: 25),
                        _detailRow(
                          'Document',
                          order['fileName']?.toString() ?? '',
                        ),
                        _detailRow(
                          'Print Shop',
                          order['shopName']?.toString() ?? '',
                        ),
                        _detailRow(
                          'Amount',
                          '₹${order['amount']}',
                        ),
                        _detailRow(
                          'Delivery Status',
                          status,
                        ),
                        const SizedBox(height: 15),
                        _buildActionButton(
                          orderId,
                          status,
                        ),
                      ],
                    ),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.grey,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
