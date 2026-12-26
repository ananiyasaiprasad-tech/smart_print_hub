import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'delivery_partner_screen.dart';
import 'dart:convert';

class PaymentScreen extends StatefulWidget {
  final String fileName;
  final String shopName;
  final double totalAmount;
  final int copies;
  final String colorMode;
  final String printSide;
  final String paperSize;
  final String pageRange;
  final String deliveryOption;
  final bool isEmergency;

  const PaymentScreen({
    super.key,
    required this.fileName,
    required this.shopName,
    required this.totalAmount,
    required this.copies,
    required this.colorMode,
    required this.printSide,
    required this.paperSize,
    required this.pageRange,
    required this.deliveryOption,
    required this.isEmergency,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String selectedPayment = 'UPI';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EE),

      appBar: AppBar(
        title: const Text(
          'Payment',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              'Complete Your Payment',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Choose your preferred payment method.',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 25),

            // Payment Summary
            const Text(
              'Payment Summary',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),

              child: Column(
                children: [

                  _summaryRow(
                    'Document',
                    widget.fileName,
                  ),

                  const Divider(height: 25),

                  _summaryRow(
                    'Print Shop',
                    widget.shopName,
                  ),

                  const Divider(height: 25),

                  _summaryRow(
  'Delivery Option',
  widget.deliveryOption,
),

const Divider(height: 25),

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [

                      const Text(
                        'Total Amount',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        '₹${widget.totalAmount.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Payment Methods
            const Text(
              'Select Payment Method',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            _paymentOption(
              value: 'UPI',
              title: 'UPI',
              subtitle: 'Google Pay, PhonePe, Paytm and more',
              icon: Icons.account_balance_wallet_outlined,
            ),

            const SizedBox(height: 12),

            _paymentOption(
              value: 'Card',
              title: 'Credit / Debit Card',
              subtitle: 'Visa, Mastercard and other cards',
              icon: Icons.credit_card_outlined,
            ),

            const SizedBox(height: 12),

            _paymentOption(
              value: 'Net Banking',
              title: 'Net Banking',
              subtitle: 'Pay using your bank account',
              icon: Icons.account_balance_outlined,
            ),

            const SizedBox(height: 12),

            _paymentOption(
              value: 'Cash on Pickup',
              title: 'Cash on Pickup',
              subtitle: 'Pay when you collect your order',
              icon: Icons.payments_outlined,
            ),

            const SizedBox(height: 30),

            // Pay Now Button
            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: () async {
                 try {
                  final response = await http.post(
                   Uri.parse('http://localhost:5000/api/orders'),
                   headers: {
                     'Content-Type': 'application/json',
                   },
                   body: jsonEncode({
                     'fileName': widget.fileName,
                     'shopName': widget.shopName,
                     'amount': widget.totalAmount,
                     'paymentMethod': selectedPayment,
                     'status': 'Confirmed',
                     'deliveryOption': widget.deliveryOption,
                     'isEmergency': widget.isEmergency,

                     // Printing details
                     'copies': widget.copies,
                     'colorMode': widget.colorMode,
                     'printSide': widget.printSide,
                     'paperSize': widget.paperSize,
                     'pageRange': widget.pageRange,
                   }),
                 );
                 if (!mounted) return;

                 if (response.statusCode == 201) {
                  final responseData = jsonDecode(response.body);

                  final String orderId =
                      responseData['orderId'].toString();
                   Navigator.push(
                     context,
                     MaterialPageRoute(
                     builder: (context) => PaymentSuccessScreen(
                       orderId: orderId,
                       fileName: widget.fileName,
                       shopName: widget.shopName,
                       amount: widget.totalAmount,
                       copies: widget.copies,
                       colorMode: widget.colorMode,
                       printSide: widget.printSide,
                       paperSize: widget.paperSize,
                       pageRange: widget.pageRange,
                       paymentMethod: selectedPayment,
                       deliveryOption: widget.deliveryOption,
                       isEmergency: widget.isEmergency,
                      ),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                       content: Text('Failed to place order'),
                      ),
                    );
                  }
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Backend connection error: $e'),
                    ),
                  );
                }
              },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),

                child: Text(
                  selectedPayment == 'Cash on Pickup'
                      ? 'Place Order'
                      : 'Pay ₹${widget.totalAmount.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            const Center(
              child: Text(
                '🔒 Secure payment',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryRow(
    String title,
    String value,
  ) {
    return Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceBetween,

      children: [

        Text(
          title,
          style: const TextStyle(
            color: Colors.grey,
          ),
        ),

        const SizedBox(width: 20),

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
    );
  }

  Widget _paymentOption({
    required String value,
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final bool isSelected =
        selectedPayment == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPayment = value;
        });
      },

      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),

          border: Border.all(
            color: isSelected
                ? Colors.blue
                : Colors.transparent,
            width: 2,
          ),
        ),

        child: Row(
          children: [

            Container(
              padding: const EdgeInsets.all(10),

              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),

              child: Icon(
                icon,
                color: Colors.blue,
                size: 26,
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            Radio<String>(
              value: value,
              groupValue: selectedPayment,
              activeColor: Colors.blue,

              onChanged: (newValue) {
                setState(() {
                  selectedPayment = newValue!;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}


// --------------------------------------------------
// PAYMENT SUCCESS SCREEN
// --------------------------------------------------

class PaymentSuccessScreen extends StatelessWidget {
  final String orderId;
  final String fileName;
  final String shopName;
  final double amount;
  final int copies;
  final String colorMode;
  final String printSide;
  final String paperSize;
  final String pageRange;
  final String paymentMethod;
  final String deliveryOption;
  final bool isEmergency;

  const PaymentSuccessScreen({
    super.key,
    required this.orderId,
    required this.fileName,
    required this.shopName,
    required this.amount,
    required this.copies,
    required this.colorMode,
    required this.printSide,
    required this.paperSize,
    required this.pageRange,
    required this.paymentMethod,
    required this.deliveryOption,
    required this.isEmergency,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EE),

      appBar: AppBar(
        title: const Text(
          'Order Confirmation',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 75,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Order Placed Successfully!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Your printing order has been confirmed.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 25),

            // Order Details
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),

              child: Column(
                children: [

                  _confirmationRow(
                    'Order ID',
                    orderId,
                  ),

                  const Divider(height: 25),

                  _confirmationRow(
                    'Document',
                    fileName,
                  ),

                  const Divider(height: 25),

                  _confirmationRow(
                    'Print Shop',
                    shopName,
                  ),

                  const Divider(height: 25),

                  _confirmationRow(
                    'Copies',
                    copies.toString(),
                  ),

                  const Divider(height: 25),

                  _confirmationRow(
                    'Color',
                    colorMode,
                  ),

                  const Divider(height: 25),

                  _confirmationRow(
                    'Print Side',
                    printSide,
                  ),

                  const Divider(height: 25),

                  _confirmationRow(
                    'Paper Size',
                    paperSize,
                  ),

                  const Divider(height: 25),

                  _confirmationRow(
                    'Page Range',
                    pageRange,
                  ),

                  const Divider(height: 25),

                  _confirmationRow(
  'Payment',
  paymentMethod,
),

const Divider(height: 25),

_confirmationRow(
  'Delivery Option',
  deliveryOption,
),

const Divider(height: 25),

_confirmationRow(
  'Status',
  'Confirmed',
),

                  const Divider(height: 25),

                  if (isEmergency) ...[
  const SizedBox(height: 15),
  Container(
    width: double.infinity,
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.red.shade50,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.red.shade200),
    ),
    child: const Row(
      children: [
        Icon(Icons.bolt, color: Colors.red),
        SizedBox(width: 10),
        Expanded(
          child: Text(
            'Emergency Order — Priority Processing',
            style: TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    ),
  ),
],

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [

                      const Text(
                        'Total Amount',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        '₹${amount.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Track Order Button
            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton.icon(
               onPressed: () {
  if (deliveryOption == 'Home Delivery') {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DeliveryPartnerScreen(
          orderId: orderId,
        ),
      ),
    );
  } else {
    Navigator.popUntil(
      context,
      (route) => route.isFirst,
    );
  }
}, 

                icon: const Icon(Icons.receipt_long),

                label: Text(
  deliveryOption == 'Home Delivery'
      ? 'View Delivery Partners'
      : 'Back to Home',
  style: const TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.bold,
  ),
),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'You can track your order from My Orders.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey,
                fontSize: 13,
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _confirmationRow(
    String title,
    String value,
  ) {
    return Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceBetween,

      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [

        Text(
          title,
          style: const TextStyle(
            color: Colors.grey,
          ),
        ),

        const SizedBox(width: 15),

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
    );
  }
}