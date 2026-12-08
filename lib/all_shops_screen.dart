import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AllShopsScreen extends StatefulWidget {
  const AllShopsScreen({super.key});

  @override
  State<AllShopsScreen> createState() => _AllShopsScreenState();
}

class _AllShopsScreenState extends State<AllShopsScreen> {
  List<dynamic> shops = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    fetchShops();
  }

  Future<void> fetchShops() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final response = await http.get(
        Uri.parse('http://localhost:5000/api/shops'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (!mounted) return;

        setState(() {
          shops = data as List<dynamic>;
          isLoading = false;
        });
      } else {
        if (!mounted) return;

        setState(() {
          errorMessage = 'Failed to load shops.';
          isLoading = false;
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Unable to connect to server. Check that your backend is running.';
        isLoading = false;
      });
    }
  }

  String shopValue(dynamic shop, String key, String fallback) {
    final value = shop[key];
    return value == null ? fallback : value.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EE),
      appBar: AppBar(
        title: const Text(
          'Print Shops',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFF7F4EE),
        elevation: 0,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 55,
                          color: Colors.red,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          errorMessage!,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: fetchShops,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                )
              : shops.isEmpty
                  ? const Center(child: Text('No print shops available.'))
                  : RefreshIndicator(
                      onRefresh: fetchShops,
                      child: ListView(
                        padding: const EdgeInsets.all(16),
                        children: [
                          const Text(
                            'Available Print Shops',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Compare shop ratings, distance, prices and availability.',
                            style: TextStyle(color: Colors.grey),
                          ),
                          const SizedBox(height: 18),
                          ...shops.map((shop) {
                            final name = shopValue(
                              shop,
                              'name',
                              'Print Shop',
                            );
                            final distance = shopValue(
                              shop,
                              'distance',
                              'N/A',
                            );
                            final rating = shopValue(
                              shop,
                              'rating',
                              'N/A',
                            );
                            final price = shopValue(
                              shop,
                              'price',
                              'N/A',
                            );
                            final wait = shopValue(
                              shop,
                              'wait',
                              'N/A',
                            );
                            final available = shop['available'] == true;

                            return Card(
                              margin: const EdgeInsets.only(bottom: 14),
                              color: Colors.white,
                              elevation: 2,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                            color: Colors.blue.shade50,
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: const Icon(
                                            Icons.store,
                                            color: Colors.blue,
                                            size: 28,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Text(
                                            name,
                                            style: const TextStyle(
                                              fontSize: 17,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 16),
                                    Text('Distance: $distance km'),
                                    const SizedBox(height: 6),
                                    Text('Rating: ⭐ $rating'),
                                    const SizedBox(height: 6),
                                    Text('Starting price: ₹$price'),
                                    const SizedBox(height: 6),
                                    Text('Estimated wait: $wait minutes'),
                                    const SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Icon(
                                          available
                                              ? Icons.check_circle
                                              : Icons.cancel,
                                          size: 18,
                                          color: available
                                              ? Colors.green
                                              : Colors.red,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          available ? 'Available' : 'Currently unavailable',
                                          style: TextStyle(
                                            color: available
                                                ? Colors.green
                                                : Colors.red,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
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
}