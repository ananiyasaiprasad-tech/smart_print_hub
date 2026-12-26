
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class DeliveryPartnerScreen extends StatefulWidget {
  final String orderId;

  const DeliveryPartnerScreen({
    super.key,
    required this.orderId,
  });

  @override
  State<DeliveryPartnerScreen> createState() =>
      _DeliveryPartnerScreenState();
}

class _DeliveryPartnerScreenState
    extends State<DeliveryPartnerScreen> {

  String? selectedPartner;

  bool isLoading = false;

  final List<Map<String, String>> partners = [
    {
      'name': 'Delivery Partner 1',
      'vehicle': 'Bike Delivery',
    },
    {
      'name': 'Delivery Partner 2',
      'vehicle': 'Bike Delivery',
    },
    {
      'name': 'Delivery Partner 3',
      'vehicle': 'Two-Wheeler Delivery',
    },
  ];

  Future<void> requestDelivery() async {
    if (selectedPartner == null) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final response = await http.put(
        Uri.parse(
          'http://localhost:5000/api/orders/${widget.orderId}/delivery-request',
        ),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'partnerName': selectedPartner,
        }),
      );

      if (!mounted) return;

      if (response.statusCode == 200) {

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '$selectedPartner requested successfully!',
            ),
            backgroundColor: Colors.green,
          ),
        );

      } else {

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Failed to send request: ${response.body}',
            ),
            backgroundColor: Colors.red,
          ),
        );
      }

    } catch (e) {

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Backend connection error: $e',
          ),
          backgroundColor: Colors.red,
        ),
      );

    } finally {

      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EE),

      appBar: AppBar(
        title: const Text(
          'Delivery Partners',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              'Available Delivery Partners',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Select a delivery partner for your order.',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              'Order ID: ${widget.orderId}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: partners.length,

                itemBuilder: (context, index) {

                  final partner = partners[index];

                  final bool isSelected =
                      selectedPartner == partner['name'];

                  return GestureDetector(
                    onTap: isLoading
                        ? null
                        : () {
                            setState(() {
                              selectedPartner = partner['name'];
                            });
                          },

                    child: Card(
                      color: Colors.white,

                      margin: const EdgeInsets.only(
                        bottom: 15,
                      ),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),

                        side: BorderSide(
                          color: isSelected
                              ? Colors.blue
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),

                      child: ListTile(
                        contentPadding: const EdgeInsets.all(15),

                        leading: CircleAvatar(
                          radius: 25,

                          backgroundColor:
                              Colors.blue.shade50,

                          child: const Icon(
                            Icons.delivery_dining,
                            color: Colors.blue,
                            size: 30,
                          ),
                        ),

                        title: Text(
                          partner['name']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        subtitle: Text(
                          partner['vehicle']!,
                        ),

                        trailing: Icon(
                          isSelected
                              ? Icons.check_circle
                              : Icons.radio_button_unchecked,

                          color: isSelected
                              ? Colors.blue
                              : Colors.grey,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: selectedPartner == null || isLoading
                    ? null
                    : requestDelivery,

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),

                child: isLoading
                    ? const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Text(
                        'Select Delivery Partner',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 15),

            const Center(
              child: Text(
                'Demo delivery partners. Actual availability will be connected through MongoDB.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
