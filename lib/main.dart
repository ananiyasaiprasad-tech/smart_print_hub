import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'payment_screen.dart';
import 'package:file_picker/file_picker.dart';
import 'shop_login_screen.dart';
import 'profile_screen.dart';
import 'all_shops_screen.dart';
import 'shop_map_screen.dart';
import 'delivery_partner_login_screen.dart';
import 'live_delivery_tracking_screen.dart';


void main() {
  runApp(const SmartPrintHub());
}

class SmartPrintHub extends StatelessWidget {
  const SmartPrintHub({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SmartPrint Hub',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

// ================= HOME SCREEN =================

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EE),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Row(
          children: [
            Icon(
              Icons.print,
              color: Colors.blue,
              size: 30,
            ),
            SizedBox(width: 10),
            Text(
              'SmartPrint Hub',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Hello! 👋',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Print smarter, faster and easier.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.cloud_upload_outlined,
                    color: Colors.white,
                    size: 45,
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'Upload your document',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Upload PDF, DOCX or images and customize your printing.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 18),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const UploadDocumentScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.blue,
                    ),
                    child: const Text(
                      'Upload Document',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'Quick Actions',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(
  child: GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const AllShopsScreen(),
        ),
      );
    },
    child: _quickAction(
      Icons.store_outlined,
      'Find Shops',
    ),
  ),
),
                const SizedBox(width: 15),
              Expanded(
               child: GestureDetector(
                 onTap: () {
                   Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const OrderHistoryScreen(),
                      ),
                    );
                  },

                  
                      
                  child: _quickAction(
                    Icons.receipt_long_outlined,
                    'My Orders',
                  ),
                ),
              ),  
              ],
            ),
          const SizedBox(height: 15),

  SizedBox(
  width: double.infinity,
  child: ElevatedButton.icon(
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const ShopMapScreen(),
        ),
      );
    },
    icon: const Icon(Icons.map_outlined),
    label: const Text(
      'View Shops on Map',
      style: TextStyle(fontWeight: FontWeight.bold),
    ),
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  ),
),        

SizedBox(
  width: double.infinity,
  child: ElevatedButton.icon(
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ShopLoginScreen(
  onLoginSuccess: (token, shopName) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ShopOrdersScreen(
          token: token,
          shopName: shopName,
        ),
      ),
    );
  },
),
        ),
      );
    },
    icon: const Icon(Icons.store),
    label: const Text(
      'Shop Order Management',
      style: TextStyle(
        fontWeight: FontWeight.bold,
      ),
    ),
    style: ElevatedButton.styleFrom(
      padding: const EdgeInsets.symmetric(
        vertical: 15,
      ),
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  ),
),

const SizedBox(height: 10),

SizedBox(
  width: double.infinity,
  child: ElevatedButton.icon(
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              const DeliveryPartnerLoginScreen(),
        ),
      );
    },
    icon: const Icon(Icons.delivery_dining),
    label: const Text(
      'Delivery Partner Login',
      style: TextStyle(
        fontWeight: FontWeight.bold,
      ),
    ),
    style: ElevatedButton.styleFrom(
      padding: const EdgeInsets.symmetric(
        vertical: 15,
      ),
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  ),
),
],
        ),
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        onDestinationSelected: (index) {
  if (index == 1) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AllShopsScreen(),
      ),
    );
  } else if (index == 2) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const OrderHistoryScreen(),
      ),
    );
  } else if (index == 3) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ProfileScreen(),
      ),
    );
  }
},
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.store_outlined),
                label: 'Shops',
              ),
              NavigationDestination(
                icon: Icon(Icons.receipt_long_outlined),
                label: 'Orders',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline),
                label: 'Profile',
              ),
            ],
          ),
        );
      }

  Widget _quickAction(IconData icon, String title) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: Colors.blue,
            size: 32,
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ================= UPLOAD SCREEN =================

class UploadDocumentScreen extends StatefulWidget {
  const UploadDocumentScreen({super.key});

  @override
  State<UploadDocumentScreen> createState() =>
      _UploadDocumentScreenState();
}

class _UploadDocumentScreenState
    extends State<UploadDocumentScreen> {
  String? selectedFileName;

  Future<void> pickFile() async {
    final file = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: [
        'pdf',
        'doc',
        'docx',
        'jpg',
        'jpeg',
        'png',
      ],
    );

    if (file != null) {
      setState(() {
        selectedFileName = file.name;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EE),

      appBar: AppBar(
        title: const Text(
          'Upload Document',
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
              'Select your document',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Choose a document that you want to print.',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 30),

            GestureDetector(
              onTap: pickFile,
              child: Container(
                width: double.infinity,
                height: 220,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.blue,
                    width: 1.5,
                  ),
                ),
                child: Column(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.cloud_upload_outlined,
                      size: 60,
                      color: Colors.blue,
                    ),

                    const SizedBox(height: 15),

                    Text(
                      selectedFileName ??
                          'Tap to choose a file',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'PDF, DOC, DOCX, JPG or PNG',
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: selectedFileName == null
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                PrintSettingsScreen(
                              fileName: selectedFileName!,
                            ),
                          ),
                        );
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Continue to Print Settings',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= PRINT SETTINGS SCREEN =================

class PrintSettingsScreen extends StatefulWidget {
  final String fileName;

  const PrintSettingsScreen({
    super.key,
    required this.fileName,
  });

  @override
  State<PrintSettingsScreen> createState() =>
      _PrintSettingsScreenState();
}

class _PrintSettingsScreenState
    extends State<PrintSettingsScreen> {

  int copies = 1;
  bool isEmergency = false;

static const double emergencyFee = 30.0;

double get totalPrice =>
    price + (isEmergency ? emergencyFee : 0.0);

  String colorMode = 'Black & White';

  String printSide = 'Single-sided';

  String paperSize = 'A4';

  String pageRange = 'All Pages';

  double get price {
    double pricePerPage;

    if (colorMode == 'Color') {
      pricePerPage = 5.0;
    } else {
      pricePerPage = 2.0;
    }

    if (paperSize == 'A3') {
      pricePerPage += 2.0;
    }

    if (printSide == 'Double-sided') {
      pricePerPage += 0.50;
    }

    return pricePerPage * copies;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EE),

      appBar: AppBar(
        title: const Text(
          'Print Settings',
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
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            // Selected file
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.description,
                    color: Colors.blue,
                    size: 35,
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Text(
                      widget.fileName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Number of Copies',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.circular(14),
              ),
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [

                  IconButton(
                    onPressed: copies > 1
                        ? () {
                            setState(() {
                              copies--;
                            });
                          }
                        : null,
                    icon: const Icon(
                      Icons.remove_circle_outline,
                    ),
                  ),

                  Text(
                    '$copies',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  IconButton(
                    onPressed: () {
                      setState(() {
                        copies++;
                      });
                    },
                    icon: const Icon(
                      Icons.add_circle_outline,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Color Mode',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            _choiceCard(
              title: 'Black & White',
              icon: Icons.print_outlined,
              selected: colorMode ==
                  'Black & White',
              onTap: () {
                setState(() {
                  colorMode = 'Black & White';
                });
              },
            ),

            const SizedBox(height: 10),

            _choiceCard(
              title: 'Color',
              icon: Icons.color_lens_outlined,
              selected: colorMode == 'Color',
              onTap: () {
                setState(() {
                  colorMode = 'Color';
                });
              },
            ),

            const SizedBox(height: 25),

            const Text(
              'Print Side',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _choiceCard(
                    title: 'Single-sided',
                    icon: Icons.description_outlined,
                    selected:
                        printSide ==
                            'Single-sided',
                    onTap: () {
                      setState(() {
                        printSide =
                            'Single-sided';
                      });
                    },
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: _choiceCard(
                    title: 'Double-sided',
                    icon: Icons.menu_book_outlined,
                    selected:
                        printSide ==
                            'Double-sided',
                    onTap: () {
                      setState(() {
                        printSide =
                            'Double-sided';
                      });
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            const Text(
              'Paper Size',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _choiceCard(
                    title: 'A4',
                    icon: Icons.description_outlined,
                    selected: paperSize == 'A4',
                    onTap: () {
                      setState(() {
                        paperSize = 'A4';
                      });
                    },
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: _choiceCard(
                    title: 'A3',
                    icon: Icons.article_outlined,
                    selected: paperSize == 'A3',
                    onTap: () {
                      setState(() {
                        paperSize = 'A3';
                      });
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            const Text(
              'Page Range',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            DropdownButtonFormField<String>(
              initialValue: pageRange,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'All Pages',
                  child: Text('All Pages'),
                ),
                DropdownMenuItem(
                  value: 'Selected Pages',
                  child: Text('Selected Pages'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    pageRange = value;
                  });
                }
              },
            ),

            const SizedBox(height: 30),

          
Container(
  width: double.infinity,
  padding: const EdgeInsets.all(16),
  decoration: BoxDecoration(
    color: isEmergency
        ? Colors.red.shade50
        : Colors.white,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(
      color: isEmergency
          ? Colors.red
          : Colors.grey.shade300,
    ),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          const Icon(
            Icons.bolt,
            color: Colors.red,
            size: 30,
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'Emergency Print',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Priority processing for urgent orders',
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
          Switch(
            value: isEmergency,
            activeThumbColor: Colors.red,
            onChanged: (value) {
              setState(() {
                isEmergency = value;
              });
            },
          ),
        ],
      ),
      if (isEmergency) ...[
        const SizedBox(height: 8),
        const Text(
          'Emergency fee: +₹30.00',
          style: TextStyle(
            color: Colors.red,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ],
  ),
),

const SizedBox(height: 20),

            // Price
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius:
                    BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Estimated Price',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    '₹${totalPrice.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                 Navigator.push(
                  context,
                  MaterialPageRoute(
                   builder: (context) => ShopSelectionScreen(
                     fileName: widget.fileName,
                     price: price,
                     isEmergency: isEmergency,
                     colorMode: colorMode,
                     printSide: printSide,
                     paperSize: paperSize,
                     copies: copies,
                     pageRange: pageRange,

                    ),
                   ),
                  );
                 },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Continue to Find Shops',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _choiceCard({
    required String title,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected
              ? Colors.blue.shade50
              : Colors.white,
          borderRadius:
              BorderRadius.circular(14),
          border: Border.all(
            color: selected
                ? Colors.blue
                : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: selected
                  ? Colors.blue
                  : Colors.grey,
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontWeight: selected
                      ? FontWeight.bold
                      : FontWeight.normal,
                ),
              ),
            ),

            if (selected)
              const Icon(
                Icons.check_circle,
                color: Colors.blue,
              ),
          ],
        ),
      ),
    );
  }
}
// ================= SHOP SELECTION SCREEN =================

class ShopSelectionScreen extends StatefulWidget {
  final String fileName;
  final String colorMode;
  final String printSide;
  final String paperSize;
  final int copies;
  final String pageRange;
  final double price;
  final bool isEmergency;

  const ShopSelectionScreen({
    super.key,
    required this.fileName,
    required this.colorMode,
    required this.printSide,
    required this.paperSize,
    required this.copies,
    required this.pageRange,
    required this.price,
    required this.isEmergency,
  });

  @override
  State<ShopSelectionScreen> createState() =>
      _ShopSelectionScreenState();
}

class _ShopSelectionScreenState
    extends State<ShopSelectionScreen> {
  List<dynamic> shops = [];

  Map<String, dynamic> queueData = {};

  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    fetchShops();
  }

  // Fetch shops from backend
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
       final loadedShops =
           json.decode(response.body); 

        setState(() {
          shops = loadedShops;
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = 'Failed to load shops.';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage =
            'Unable to connect to server.';
        isLoading = false;
      });
    }
  }

  // Fetch queue prediction for a shop
Future<void> fetchQueuePrediction(String shopName) async {
  try {
    final response = await http.get(
      Uri.parse(
        'http://localhost:5000/api/shops/$shopName/queue',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      setState(() {
        queueData[shopName] = data;
      });
    }
  } catch (e) {
    print('Queue prediction error: $e');
  }
}

  // AI recommendation score
  double calculateScore(Map<String, dynamic> shop) {
    final double shopPrice =
        (shop['price'] as num).toDouble();

    final double distance =
        (shop['distance'] as num).toDouble();

    final double rating =
        (shop['rating'] as num).toDouble();

    final double waitTime =
    ((queueData[shop['name']]?['estimatedWaitTime'] ??
            shop['wait']) as num)
        .toDouble();

    // Get maximum values from the currently available shops
  double maxPrice = 0;
  double maxDistance = 0;
  double maxWaitTime = 0;

  for (final shopData in shops) {
    final currentShop =
        Map<String, dynamic>.from(shopData);

    final double currentPrice =
        (currentShop['price'] as num).toDouble();

    final double currentDistance =
        (currentShop['distance'] as num).toDouble();

    final double currentWait =
    ((queueData[currentShop['name']]?['estimatedWaitTime'] ??
            currentShop['wait']) as num)
        .toDouble();

    if (currentPrice > maxPrice) {
      maxPrice = currentPrice;
    }

    if (currentDistance > maxDistance) {
      maxDistance = currentDistance;
    }

    if (currentWait > maxWaitTime) {
      maxWaitTime = currentWait;
    }
  }

  // Prevent division by zero
  if (maxPrice == 0) {
    maxPrice = 1;
  }

  if (maxDistance == 0) {
    maxDistance = 1;
  }

  if (maxWaitTime == 0) {
    maxWaitTime = 1;
  }

  // Higher score = better shop

  // Lower price is better
  final double priceScore =
      (maxPrice - shopPrice) / maxPrice;

  // Lower distance is better
  final double distanceScore =
      (maxDistance - distance) / maxDistance;

  // Higher rating is better
  final double ratingScore =
      rating / 5.0;

  // Lower waiting time is better
  final double waitingScore =
      (maxWaitTime - waitTime) / maxWaitTime;

  // Weighted AI recommendation score
  final double finalScore =
      (priceScore * 0.30) +
      (distanceScore * 0.25) +
      (ratingScore * 0.25) +
      (waitingScore * 0.20);

  return finalScore;
}

String getRecommendationPercentage(
    Map<String, dynamic> shop) {
  final double score = calculateScore(shop);

  final int percentage = (score * 100).round();

  return '$percentage%';
}

  @override
  Widget build(BuildContext context) {
    // Find recommended shop
    Map<String, dynamic>? recommendedShop;
    // Consider only available shops for AI recommendation
    final availableShops = shops.where((shopData) {
    final shop =
        Map<String, dynamic>.from(shopData);

    return shop['available'] == true;
  }).toList();
  if (availableShops.isNotEmpty) {
      recommendedShop =
          Map<String, dynamic>.from(availableShops.first);

      double highestScore =
          calculateScore(recommendedShop);

      for (final shopData in availableShops) {
        final shop =
            Map<String, dynamic>.from(shopData);

        final double score =
            calculateScore(shop);

        if (score > highestScore) {
          highestScore = score;
          recommendedShop = shop;
        }
      }
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EE),

      appBar: AppBar(
        title: const Text(
          'Select Print Shop',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )

          : errorMessage != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 60,
                          color: Colors.red,
                        ),

                        const SizedBox(height: 15),

                        Text(
                          errorMessage!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                          ),
                        ),

                        const SizedBox(height: 20),

                        ElevatedButton.icon(
                          onPressed: fetchShops,
                          icon: const Icon(
                            Icons.refresh,
                          ),
                          label: const Text(
                            'Retry',
                          ),
                        ),
                      ],
                    ),
                  ),
                )

              : shops.isEmpty
                  ? const Center(
                      child: Text(
                        'No print shops available.',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )

                  : SingleChildScrollView(
                      padding: const EdgeInsets.all(20),

                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [
                          const Text(
                            'Choose a Print Shop',
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          const Text(
                            'Our intelligent system compares price, distance, rating and waiting time.',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 15,
                            ),
                          ),

                          const SizedBox(height: 25),

                          // AI recommendation
                          if (recommendedShop != null)
                            Container(
                              width: double.infinity,
                              padding:
                                  const EdgeInsets.all(16),

                              decoration: BoxDecoration(
                                color:
                                    Colors.blue.shade50,
                                borderRadius:
                                    BorderRadius.circular(
                                        16),
                                border: Border.all(
                                  color:
                                      Colors.blue.shade100,
                                ),
                              ),

                              child: Row(
                                children: [
                                  Container(
                                    padding:
                                        const EdgeInsets.all(
                                            10),

                                    decoration:
                                        BoxDecoration(
                                      color:
                                          Colors.blue.shade100,
                                      shape:
                                          BoxShape.circle,
                                    ),

                                    child: const Icon(
                                      Icons.auto_awesome,
                                      color: Colors.blue,
                                      size: 28,
                                    ),
                                  ),

                                  const SizedBox(width: 12),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment
                                              .start,
                                      children: [
                                        const Text(
                                          'AI Recommended',
                                          style: TextStyle(
                                            fontWeight:
                                                FontWeight.bold,
                                            color: Colors.blue,
                                            fontSize: 16,
                                          ),
                                        ),

                                        const SizedBox(
                                            height: 4),

                                        Text(
                                          recommendedShop[
                                              'name'],
                                          style:
                                              const TextStyle(
                                            fontWeight:
                                                FontWeight.bold,
                                            fontSize: 15,
                                          ),
                                        ),

                                        const SizedBox(
                                            height: 4),

                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            const Text(
                                              'Best overall choice based on price, distance, rating and waiting time.',
                                             style: TextStyle(
                                               fontSize: 13,
                                            ),
                                         ),

                                         const SizedBox(height: 8),

                                         Text(
                                           'Recommendation Score: '
                                           '${getRecommendationPercentage(recommendedShop)}',
                                           style: const TextStyle(
                                             fontSize: 13,
                                             fontWeight: FontWeight.bold,
                                             color: Colors.blue,
                                            ),
                                         ),
                                       ],
                                      ),
                                      
                                    ],
                                  ),
                                  ),
                                ],
                              ),
                            ),

                          const SizedBox(height: 25),

                          // Shop cards
                          ...shops.map((shopData) {
                            final shop =
                                Map<String, dynamic>.from(
                                    shopData);

                            final bool isRecommended =
                                recommendedShop != null &&
                                shop['name'] ==
                                    recommendedShop['name'];

                            return _shopCard(
                              context,
                              shop,
                              isRecommended,
                            );
                          }),
                        ],
                      ),
                    ),
    );
  }

  Widget _shopCard(
    BuildContext context,
    Map<String, dynamic> shop,
    bool isRecommended,
  ) {
    final String shopName =
        shop['name'].toString();

    final double distance =
        (shop['distance'] as num).toDouble();

    final double rating =
        (shop['rating'] as num).toDouble();

    final int predictedWait =
        queueData[shopName]?['estimatedWaitTime'] ??
        (shop['wait'] as num).toInt();

    final int queueLength =
        queueData[shopName]?['queueLength'] ?? 0;

    final double price =
        (shop['price'] as num).toDouble();

    final bool available =
        shop['available'] == true;

    return Container(
      width: double.infinity,
      margin:
          const EdgeInsets.only(bottom: 18),
      padding:
          const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(18),

        border: isRecommended
            ? Border.all(
                color: Colors.blue,
                width: 2,
              )
            : null,

        boxShadow: [
          BoxShadow(
            blurRadius: 8,
            color:
                Colors.black.withOpacity(0.06),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [
          // AI badge
          if (isRecommended)
            Container(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 5,
              ),

              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius:
                    BorderRadius.circular(20),
              ),

              child: const Row(
                mainAxisSize:
                    MainAxisSize.min,
                children: [
                  Icon(
                    Icons.auto_awesome,
                    size: 15,
                    color: Colors.blue,
                  ),

                  SizedBox(width: 5),

                  Text(
                    'AI Recommended',
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight:
                          FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

          if (isRecommended)
            const SizedBox(height: 12),

          // Shop information
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.all(12),

                decoration: BoxDecoration(
                  color:
                      Colors.blue.shade50,
                  borderRadius:
                      BorderRadius.circular(12),
                ),

                child: const Icon(
                  Icons.store,
                  color: Colors.blue,
                  size: 30,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [
                    Text(
                      shopName,
                      style:
                          const TextStyle(
                        fontSize: 17,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      '${distance.toStringAsFixed(1)} km  •  ⭐ ${rating.toStringAsFixed(1)}',
                      style:
                          const TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Row(
  children: [
    const Icon(
      Icons.access_time,
      size: 18,
      color: Colors.green,
    ),

    const SizedBox(width: 6),

    Text(
      'Estimated Wait: $predictedWait mins',
      style: const TextStyle(
        color: Colors.green,
        fontWeight: FontWeight.w600,
      ),
    ),

    const Spacer(),

    Text(
      '₹${price.toStringAsFixed(2)}',
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.blue,
      ),
    ),
  ],
),

const SizedBox(height: 8),

Row(
  children: [
    const Icon(
      Icons.queue,
      size: 18,
      color: Colors.orange,
    ),

    const SizedBox(width: 6),

    Text(
      'Queue: $queueLength orders',
      style: const TextStyle(
        color: Colors.orange,
        fontWeight: FontWeight.w600,
      ),
    ),
  ],
),

          const SizedBox(height: 8),

          // Availability
          Row(
            children: [
              Icon(
                available
                    ? Icons.check_circle
                    : Icons.cancel,
                size: 17,
                color: available
                    ? Colors.green
                    : Colors.red,
              ),

              const SizedBox(width: 6),

              Text(
                available
                    ? 'Available'
                    : 'Currently unavailable',
                style: TextStyle(
                  color: available
                      ? Colors.green
                      : Colors.red,
                  fontWeight:
                      FontWeight.w600,
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          SizedBox(
            width: double.infinity,
            height: 48,

            child: ElevatedButton(
              onPressed: available
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              OrderSummaryScreen(
                            fileName:
                                widget.fileName,
                            shopName:
                                shopName,
                            price:
                                price,
                            colorMode:
                                widget.colorMode,
                            printSide:
                                widget.printSide,
                            paperSize:
                                widget.paperSize,
                            copies:
                                widget.copies,
                            pageRange:
                                widget.pageRange,
                            isEmergency: widget.isEmergency,
                          ),
                        ),
                      );
                    }
                  : null,

              style:
                  ElevatedButton.styleFrom(
                backgroundColor:
                    Colors.blue,
                foregroundColor:
                    Colors.white,

                shape:
                    RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(
                          12),
                ),
              ),

              child: Text(
                isRecommended
                    ? 'Select Recommended Shop'
                    : 'Select Shop',

                style:
                    const TextStyle(
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ================= ORDER SUMMARY SCREEN =================


class OrderSummaryScreen extends StatefulWidget {
  final String fileName;
  final String shopName;
  final double price;
  final String colorMode;
  final String printSide;
  final String paperSize;
  final int copies;
  final String pageRange;
  final bool isEmergency;

  const OrderSummaryScreen({
    super.key,
    required this.fileName,
    required this.shopName,
    required this.price,
    required this.colorMode,
    required this.printSide,
    required this.paperSize,
    required this.copies,
    required this.pageRange,
    required this.isEmergency,
  });

  @override
  State<OrderSummaryScreen> createState() =>
      _OrderSummaryScreenState();
}

class _OrderSummaryScreenState extends State<OrderSummaryScreen> {

  String deliveryOption = 'Self-Pickup';

  @override
  Widget build(BuildContext context) {

    final double totalAmount =
        widget.price + 5 + (widget.isEmergency ? 30.0 : 0.0);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EE),

      appBar: AppBar(
        title: const Text(
          'Order Summary',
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
              'Review Your Order',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Check your printing details before payment.',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 25),

            // Document
            _sectionTitle('Document'),

            const SizedBox(height: 10),

            _infoCard(
              icon: Icons.description_outlined,
              title: widget.fileName,
              subtitle: 'Selected document',
            ),

            const SizedBox(height: 25),

            // Print shop
            _sectionTitle('Print Shop'),

            const SizedBox(height: 10),

            _infoCard(
              icon: Icons.store_outlined,
              title: widget.shopName,
              subtitle: '⭐ 4.7  •  0.8 km  •  Open',
            ),

            const SizedBox(height: 25),

            // Printing details
            _sectionTitle('Printing Details'),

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

                  _detailRow(
                    'Number of Copies',
                    widget.copies.toString(),
                  ),

                  const Divider(height: 25),

                  _detailRow(
                    'Color',
                    widget.colorMode,
                  ),

                  const Divider(height: 25),

                  _detailRow(
                    'Print Side',
                    widget.printSide,
                  ),

                  const Divider(height: 25),

                  _detailRow(
                    'Paper Size',
                    widget.paperSize,
                  ),

                  const Divider(height: 25),

                  _detailRow(
                    'Page Range',
                    widget.pageRange,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Delivery option
            _sectionTitle('Delivery Option'),

            const SizedBox(height: 10),

            Material(
  color: Colors.white,
  borderRadius: BorderRadius.circular(16),
  clipBehavior: Clip.antiAlias,
  child: Column(
                children: [

                  RadioListTile<String>(
                    value: 'Self-Pickup',
                    groupValue: deliveryOption,

                    onChanged: (value) {
                      setState(() {
                        deliveryOption = value!;
                      });
                    },

                    title: const Text(
                      'Self-Pickup',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: const Text(
                      'Collect your printed documents from the shop.',
                    ),

                    secondary: const Icon(
                      Icons.store,
                      color: Colors.blue,
                    ),
                  ),

                  const Divider(height: 1),

                  RadioListTile<String>(
                    value: 'Home Delivery',
                    groupValue: deliveryOption,

                    onChanged: (value) {
                      setState(() {
                        deliveryOption = value!;
                      });
                    },

                    title: const Text(
                      'Home Delivery',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: const Text(
                      'Get your printed documents delivered to your home.',
                    ),

                    secondary: const Icon(
                      Icons.delivery_dining,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Price details
            _sectionTitle('Price Details'),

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

                  _priceRow(
                    'Printing Cost',
                    widget.price,
                  ),

                  const SizedBox(height: 12),

                  _priceRow(
                    'Service Fee',
                    5.0,
                  ),

                  if (widget.isEmergency) ...[
                    const SizedBox(height: 12),

                    _priceRow(
                      'Emergency Surcharge',
                      30.0,
                    ),
                  ],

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
                        '₹${totalAmount.toStringAsFixed(2)}',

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

            // Place order button
            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(

                onPressed: () {

                  Navigator.push(
                    context,

                    MaterialPageRoute(
                      builder: (context) => PaymentScreen(

                        fileName: widget.fileName,
                        shopName: widget.shopName,
                        totalAmount: widget.price + 5 +
      (widget.isEmergency ? 30.0 : 0.0),
                        copies: widget.copies,
                        colorMode: widget.colorMode,
                        printSide: widget.printSide,
                        paperSize: widget.paperSize,
                        pageRange: widget.pageRange,
                        isEmergency: widget.isEmergency,
                        deliveryOption: deliveryOption,
                      ),
                    ),
                  );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),

                child: const Text(
                  'Place Order & Pay',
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

  // Section title
  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  // Information card
  Widget _infoCard({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),

      child: Row(
        children: [

          Container(
            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(12),
            ),

            child: Icon(
              icon,
              color: Colors.blue,
              size: 28,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Printing details row
  Widget _detailRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [

        Text(
          title,
          style: const TextStyle(
            color: Colors.grey,
          ),
        ),

        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // Price row
  Widget _priceRow(String title, double amount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [

        Text(
          title,
          style: const TextStyle(
            color: Colors.grey,
          ),
        ),

        Text(
          '₹${amount.toStringAsFixed(2)}',
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}


// ================= ORDER HISTORY SCREEN =================

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  List<dynamic> orders = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    fetchOrders();
  }

  Future<void> fetchOrders() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final response = await http.get(
        Uri.parse('http://localhost:5000/api/orders'),
      );

      if (response.statusCode == 200) {
        setState(() {
          orders = json.decode(response.body);
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = 'Failed to load orders.';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Unable to connect to server.';
        isLoading = false;
      });
    }
  }

  String formatDate(dynamic dateValue) {
    if (dateValue == null) {
      return 'Date not available';
    }

    try {
      final date = DateTime.parse(dateValue.toString());

      final day = date.day.toString().padLeft(2, '0');
      final month = date.month.toString().padLeft(2, '0');
      final year = date.year.toString();

      final hour = date.hour == 0
          ? 12
          : (date.hour > 12 ? date.hour - 12 : date.hour);

      final minute = date.minute.toString().padLeft(2, '0');
      final period = date.hour >= 12 ? 'PM' : 'AM';

      return '$day/$month/$year  $hour:$minute $period';
    } catch (e) {
      return 'Date not available';
    }
  }

  String getValue(dynamic value, String defaultValue) {
    if (value == null || value.toString().isEmpty) {
      return defaultValue;
    }

    return value.toString();
  }

  Color getStatusColor(String status) {
  switch (status.toLowerCase()) {
    case 'confirmed':
      return Colors.blue;

    case 'printing':
      return Colors.orange;

    case 'ready for pickup':
      return Colors.purple;

    case 'completed':
      return Colors.green;

    default:
      return Colors.grey;
  }
}

int getStatusStep(String status) {
  switch (status.toLowerCase()) {
    case 'confirmed':
      return 0;
    case 'printing':
      return 1;
    case 'ready for pickup':
      return 2;
    case 'completed':
      return 3;
    default:
      return 0;
  }
}

Widget _buildOrderProgress(String status) {
  final int currentStep = getStatusStep(status);

  final List<String> steps = [
    'Confirmed',
    'Printing',
    'Ready for Pickup',
    'Completed',
  ];

  final List<IconData> icons = [
    Icons.check_circle_outline,
    Icons.print,
    Icons.inventory_2_outlined,
    Icons.done_all,
  ];

  return Column(
    children: List.generate(steps.length, (index) {
      final bool completed = index <= currentStep;
      final bool isLast = index == steps.length - 1;

      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Icon(
                completed
                    ? Icons.check_circle
                    : icons[index],
                color: completed
                    ? getStatusColor(steps[index])
                    : Colors.grey.shade400,
                size: 24,
              ),

              if (!isLast)
                Container(
                  width: 2,
                  height: 35,
                  color: index < currentStep
                      ? getStatusColor(steps[index])
                      : Colors.grey.shade300,
                ),
            ],
          ),

          const SizedBox(width: 12),

          Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Text(
              steps[index],
              style: TextStyle(
                fontWeight: completed
                    ? FontWeight.bold
                    : FontWeight.normal,
                color: completed
                    ? Colors.black87
                    : Colors.grey,
              ),
            ),
          ),
        ],
      );
    }),
  );
}


int getDeliveryStatusStep(String status) {
  switch (status.toLowerCase()) {
    case 'requested':
      return 0;
    case 'accepted':
      return 1;
    case 'handed over':
      return 2;
    case 'picked up':
      return 3;
    case 'delivered':
      return 4;
    default:
      return -1;
  }
}

Widget _buildDeliveryProgress(String status) {
  final int currentStep = getDeliveryStatusStep(status);

  final List<String> steps = [
    'Delivery Requested',
    'Partner Accepted',
    'Handed Over by Shop',
    'Picked Up by Partner',
    'Delivered',
  ];

  final List<IconData> icons = [
    Icons.local_shipping_outlined,
    Icons.check_circle_outline,
    Icons.inventory_2_outlined,
    Icons.delivery_dining,
    Icons.done_all,
  ];

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        'Delivery Status: $status',
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.blue,
        ),
      ),

      const SizedBox(height: 15),

      Column(
        children: List.generate(steps.length, (index) {
          final bool completed = index <= currentStep;
          final bool isLast = index == steps.length - 1;

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Icon(
                    completed ? Icons.check_circle : icons[index],
                    color: completed ? Colors.green : Colors.grey,
                    size: 24,
                  ),

                  if (!isLast)
                    Container(
                      width: 2,
                      height: 35,
                      color: index < currentStep
                          ? Colors.green
                          : Colors.grey.shade300,
                    ),
                ],
              ),

              const SizedBox(width: 12),

              Padding(
                padding: const EdgeInsets.only(top: 3),
                child: Text(
                  steps[index],
                  style: TextStyle(
                    fontWeight: completed
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: completed
                        ? Colors.black87
                        : Colors.grey,
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    ],
  );
}


  @override
  Widget build(BuildContext context) {
    String deliveryOption = 'Self-Pickup';
    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EE),

      appBar: AppBar(
        title: const Text(
          'My Orders',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFFF7F4EE),
        elevation: 0,
      ),

      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : errorMessage != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 60,
                          color: Colors.red,
                        ),

                        const SizedBox(height: 15),

                        Text(
                          errorMessage!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                          ),
                        ),

                        const SizedBox(height: 20),

                        ElevatedButton.icon(
                          onPressed: fetchOrders,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                )
              : orders.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.receipt_long_outlined,
                              size: 70,
                              color: Colors.grey,
                            ),

                            const SizedBox(height: 15),

                            const Text(
                              'No orders yet',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 8),

                            const Text(
                              'Your orders and their current status will appear here.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : RefreshIndicator(
                      onRefresh: fetchOrders,
                      child: ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: orders.length,
                        itemBuilder: (context, index) {
                          final order = orders[index];

                          final String fileName = getValue(
                            order['fileName'],
                            'Unknown file',
                          );

                          final String shopName = getValue(
                            order['shopName'],
                            'Unknown shop',
                          );

                          final String status = getValue(
                            order['status'],
                            'Unknown',
                          );

                          final String paymentMethod = getValue(
                            order['paymentMethod'],
                            'Not available',
                          );

                          final String colorMode = getValue(
                            order['colorMode'],
                            'Not available',
                          );

                          final String printSide = getValue(
                            order['printSide'],
                            'Not available',
                          );

                          final String paperSize = getValue(
                            order['paperSize'],
                            'Not available',
                          );

                          final String pageRange = getValue(
                            order['pageRange'],
                            'Not available',
                          );

                          final String copies = getValue(
                            order['copies'],
                            'Not available',
                          );

                          final String orderDate = formatDate(
                            order['createdAt'],
                          );

                          final dynamic amountValue = order['amount'];

                          String amount = '₹0.00';

                          if (amountValue != null) {
                            final double? parsedAmount =
                                double.tryParse(amountValue.toString());

                            if (parsedAmount != null) {
                              amount = '₹${parsedAmount.toStringAsFixed(2)}';
                            } else {
                              amount = '₹$amountValue';
                            }
                          }

                          return Card(
                            margin: const EdgeInsets.only(bottom: 16),
                            elevation: 3,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),

                            child: Padding(
                              padding: const EdgeInsets.all(16),

                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  // Order header
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: Colors.blue.withOpacity(0.1),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: const Icon(
                                          Icons.print,
                                          color: Colors.blue,
                                          size: 28,
                                        ),
                                      ),

                                      const SizedBox(width: 12),

                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              shopName,
                                              style: const TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),

                                            const SizedBox(height: 4),

                                            Text(
                                              fileName,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                color: Colors.grey,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 6,
                                        ),
                                        decoration: BoxDecoration(
                                          color: getStatusColor(status).withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          status,
                                          style: TextStyle(
                                            color: getStatusColor(status),
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 18),

                                  const Divider(),

                                  const SizedBox(height: 16),

                                  // Order Status Tracking
                                  const Text(
                                    'Order Progress',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 16),

                                  
_buildOrderProgress(status),

const SizedBox(height: 18),

if (getValue(
  order['deliveryOption'],
  'Self-Pickup',
) == 'Home Delivery') ...[
  const Divider(),

  const SizedBox(height: 16),

  const Text(
    'Delivery Progress',
    style: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.bold,
    ),
  ),

  const SizedBox(height: 16),

  _buildDeliveryProgress(
    getValue(
      order['deliveryStatus'],
      'Waiting for Delivery Request',
    ),
  ),

  const SizedBox(height: 18),

  if ([
  'Picked Up',
  'Delivered',
].contains(
  getValue(order['deliveryStatus'], ''),
)) ...[
  SizedBox(
    width: double.infinity,
    child: ElevatedButton.icon(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                LiveDeliveryTrackingScreen(
              orderId: order['_id'].toString(),
            ),
          ),
        );
      },
      icon: const Icon(Icons.location_on),
      label: const Text('Track Delivery'),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(
          vertical: 14,
        ),
      ),
    ),
  ),
  const SizedBox(height: 18),
],
],

const Divider(),


                                  const SizedBox(height: 10),

                                  // Order date
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.calendar_today,
                                        size: 18,
                                        color: Colors.grey,
                                      ),

                                      const SizedBox(width: 8),

                                      const Text(
                                        'Order Date',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),

                                      const Spacer(),

                                      Flexible(
                                        child: Text(
                                          orderDate,
                                          textAlign: TextAlign.right,
                                          style: const TextStyle(
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 12),

                                  // Number of copies
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.copy,
                                        size: 18,
                                        color: Colors.grey,
                                      ),

                                      const SizedBox(width: 8),

                                      const Text(
                                        'Copies',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),

                                      const Spacer(),

                                      Text(copies),
                                    ],
                                  ),

                                  const SizedBox(height: 12),

                                  // Color mode
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.palette_outlined,
                                        size: 18,
                                        color: Colors.grey,
                                      ),

                                      const SizedBox(width: 8),

                                      const Text(
                                        'Color',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),

                                      const Spacer(),

                                      Flexible(
                                        child: Text(
                                          colorMode,
                                          textAlign: TextAlign.right,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 12),

                                  // Print side
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.flip,
                                        size: 18,
                                        color: Colors.grey,
                                      ),

                                      const SizedBox(width: 8),

                                      const Text(
                                        'Print Side',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),

                                      const Spacer(),

                                      Flexible(
                                        child: Text(
                                          printSide,
                                          textAlign: TextAlign.right,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 12),

                                  // Paper size
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.description_outlined,
                                        size: 18,
                                        color: Colors.grey,
                                      ),

                                      const SizedBox(width: 8),

                                      const Text(
                                        'Paper Size',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),

                                      const Spacer(),

                                      Text(paperSize),
                                    ],
                                  ),

                                  const SizedBox(height: 12),

                                  // Page range
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.view_list,
                                        size: 18,
                                        color: Colors.grey,
                                      ),

                                      const SizedBox(width: 8),

                                      const Text(
                                        'Page Range',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),

                                      const Spacer(),

                                      Flexible(
                                        child: Text(
                                          pageRange,
                                          textAlign: TextAlign.right,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 12),

                                  // Payment method
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.payment,
                                        size: 18,
                                        color: Colors.grey,
                                      ),

                                      const SizedBox(width: 8),

                                      const Text(
                                        'Payment',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),

                                      const Spacer(),

                                      Flexible(
                                        child: Text(
                                          paymentMethod,
                                          textAlign: TextAlign.right,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 16),

                                  const Divider(),

                                  const SizedBox(height: 10),

                                  // Amount
                                  Row(
                                    children: [
                                      const Text(
                                        'Total Amount',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      const Spacer(),

                                      Text(
                                        amount,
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
                          );
                        },
                      ),
                    ),
    );
  }
}

// ================= SHOP ORDER MANAGEMENT SCREEN =================


class ShopOrdersScreen extends StatefulWidget {
  final String token;
  final String shopName;

  const ShopOrdersScreen({
    super.key,
    required this.token,
    required this.shopName,
  });

  @override
  State<ShopOrdersScreen> createState() => _ShopOrdersScreenState();
}

class _ShopOrdersScreenState extends State<ShopOrdersScreen> {
  List<dynamic> orders = [];
  bool isLoading = true;
  String? errorMessage;
  String? updatingOrderId;

  @override
  void initState() {
    super.initState();
    fetchOrders();
  }

  Future<void> fetchOrders() async {
    if (!mounted) return;

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final response = await http.get(
        Uri.parse('http://localhost:5000/api/shop/orders'),
        headers: {
          'Authorization': 'Bearer ${widget.token}',
        },
      );

      if (!mounted) return;

      if (response.statusCode == 200) {
        setState(() {
          orders = json.decode(response.body);
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = 'Failed to load orders.';
          isLoading = false;
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Unable to connect to server.';
        isLoading = false;
      });
    }
  }

  Future<void> updateOrderStatus(
    String orderId,
    String newStatus,
  ) async {
    setState(() {
      updatingOrderId = orderId;
    });

    try {
      final response = await http.put(
        Uri.parse(
          'http://localhost:5000/api/orders/$orderId/status',
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${widget.token}',
        },
        body: json.encode({
          'status': newStatus,
        }),
      );

      if (!mounted) return;

      if (response.statusCode == 200) {
        await fetchOrders();

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Order status updated to $newStatus',
            ),
          ),
        );
      } else {
        final data = json.decode(response.body);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              data['message'] ?? 'Failed to update order status.',
            ),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to connect to server.'),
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

  // Shop hands over the document to the delivery partner
  Future<void> handoverToDeliveryPartner(String orderId) async {
    setState(() {
      updatingOrderId = orderId;
    });

    try {
      final response = await http.put(
        Uri.parse(
          'http://localhost:5000/api/shop/orders/$orderId/handover',
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${widget.token}',
        },
      );

      if (!mounted) return;

      if (response.statusCode == 200) {
        await fetchOrders();

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Document handed over to delivery partner successfully!',
            ),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        final data = json.decode(response.body);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              data['message'] ?? 'Failed to hand over document.',
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to connect to server.'),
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

  String getValue(dynamic value, String defaultValue) {
    if (value == null || value.toString().isEmpty) {
      return defaultValue;
    }

    return value.toString();
  }

  Color statusColor(String status) {
    switch (status) {
      case 'Printing':
        return Colors.orange;

      case 'Ready for Pickup':
        return Colors.blue;

      case 'Completed':
        return Colors.green;

      default:
        return Colors.green;
    }
  }

  Widget statusButton(String orderId, String status) {
    String? nextStatus;
    String buttonText = '';

    if (status == 'Confirmed') {
      nextStatus = 'Printing';
      buttonText = 'Start Printing';
    } else if (status == 'Printing') {
      nextStatus = 'Ready for Pickup';
      buttonText = 'Mark Ready';
    } else if (status == 'Ready for Pickup') {
      nextStatus = 'Completed';
      buttonText = 'Mark Completed';
    }

    if (nextStatus == null) {
      return const SizedBox.shrink();
    }

    final bool isUpdating = updatingOrderId == orderId;

    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: isUpdating
            ? null
            : () => updateOrderStatus(
                  orderId,
                  nextStatus!,
                ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: isUpdating
            ? const SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Text(
                buttonText,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }

  Widget _statCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              title,
              style: const TextStyle(fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final int totalOrders = orders.length;

    final int pendingOrders = orders.where((order) {
      return order['status']?.toString() == 'Confirmed';
    }).length;

    final int printingOrders = orders.where((order) {
      return order['status']?.toString() == 'Printing';
    }).length;

    final int completedOrders = orders.where((order) {
      return order['status']?.toString() == 'Completed';
    }).length;

    final double totalRevenue = orders
        .where((order) =>
            order['status']?.toString() == 'Completed')
        .fold<double>(
      0.0,
      (total, order) {
        final amount = double.tryParse(
              order['amount']?.toString() ?? '0',
            ) ??
            0.0;

        return total + amount;
      },
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EE),

      appBar: AppBar(
        title: Text(
          '${widget.shopName} Orders',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        backgroundColor: const Color(0xFFF7F4EE),
        elevation: 0,
        actions: [
          IconButton(
            onPressed: fetchOrders,
            tooltip: 'Refresh Orders',
            icon: const Icon(Icons.refresh),
          ),
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Logout'),
                  content: const Text(
                    'Are you sure you want to logout?',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(dialogContext);
                      },
                      child: const Text('Cancel'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(dialogContext);
                        Navigator.pop(context);
                      },
                      child: const Text('Logout'),
                    ),
                  ],
                ),
              );
            },
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
          ),
        ],
      ),

      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : errorMessage != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 60,
                          color: Colors.red,
                        ),
                        const SizedBox(height: 15),
                        Text(
                          errorMessage!,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton.icon(
                          onPressed: fetchOrders,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                )
              : orders.isEmpty
                  ? const Center(
                      child: Text(
                        'No orders available.',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  : RefreshIndicator(
                      onRefresh: fetchOrders,
                      child: ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: orders.length + 1,
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            return Padding(
                              padding: const EdgeInsets.only(
                                bottom: 16,
                              ),
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.shopName,
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  GridView.count(
                                    crossAxisCount: 2,
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    childAspectRatio: 1.7,
                                    children: [
                                      _statCard(
                                        'Total Orders',
                                        totalOrders.toString(),
                                        Icons.receipt_long,
                                        Colors.blue,
                                      ),
                                      _statCard(
                                        'Pending',
                                        pendingOrders.toString(),
                                        Icons.pending_actions,
                                        Colors.orange,
                                      ),
                                      _statCard(
                                        'Printing',
                                        printingOrders.toString(),
                                        Icons.print,
                                        Colors.green,
                                      ),
                                      _statCard(
                                        'Completed',
                                        completedOrders.toString(),
                                        Icons.check_circle,
                                        Colors.purple,
                                      ),
                                      _statCard(
                                        'Total Revenue',
                                        '₹${totalRevenue.toStringAsFixed(2)}',
                                        Icons.currency_rupee,
                                        Colors.teal,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  const Text(
                                    'Order Details',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }

                          final order =
                              Map<String, dynamic>.from(
                            orders[index - 1],
                          );

                          final bool isEmergency =
                              order['isEmergency'] == true;

                          final String orderId = getValue(
                            order['_id'],
                            '',
                          );

                          final String fileName = getValue(
                            order['fileName'],
                            'Unknown file',
                          );

                          final String shopName = getValue(
                            order['shopName'],
                            'Unknown shop',
                          );

                          final String status = getValue(
                            order['status'],
                            'Confirmed',
                          );

                          final String deliveryOption = getValue(
                            order['deliveryOption'],
                            'Self-Pickup',
                          );

                          final String deliveryStatus = getValue(
                            order['deliveryStatus'],
                            'Not Assigned',
                          );

                          final String paymentMethod = getValue(
                            order['paymentMethod'],
                            'Not available',
                          );

                          final String colorMode = getValue(
                            order['colorMode'],
                            'Not available',
                          );

                          final String printSide = getValue(
                            order['printSide'],
                            'Not available',
                          );

                          final String paperSize = getValue(
                            order['paperSize'],
                            'Not available',
                          );

                          final String copies = getValue(
                            order['copies'],
                            'Not available',
                          );

                          final String pageRange = getValue(
                            order['pageRange'],
                            'Not available',
                          );

                          final dynamic amountValue =
                              order['amount'];

                          final String amount = amountValue == null
                              ? '₹0.00'
                              : '₹${double.tryParse(amountValue.toString())?.toStringAsFixed(2) ?? amountValue}';

                          final Color currentStatusColor =
                              statusColor(status);

                          final bool isUpdating =
                              updatingOrderId == orderId;

                          return Card(
                            margin: const EdgeInsets.only(
                              bottom: 18,
                            ),
                            elevation: 3,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(18),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(18),
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding:
                                            const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                          color: Colors.blue.shade50,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: const Icon(
                                          Icons.print,
                                          color: Colors.blue,
                                          size: 30,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              shopName,
                                              style: const TextStyle(
                                                fontSize: 18,
                                                fontWeight:
                                                    FontWeight.bold,
                                              ),
                                            ),
                                            const SizedBox(height: 5),
                                            Text(
                                              fileName,
                                              maxLines: 2,
                                              overflow:
                                                  TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                color: Colors.grey,
                                              ),
                                            ),
                                            if (isEmergency) ...[
                                              const SizedBox(height: 8),
                                              Container(
                                                padding:
                                                    const EdgeInsets
                                                        .symmetric(
                                                  horizontal: 10,
                                                  vertical: 6,
                                                ),
                                                decoration: BoxDecoration(
                                                  color:
                                                      Colors.red.shade50,
                                                  border: Border.all(
                                                    color: Colors.red,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius
                                                          .circular(8),
                                                ),
                                                child: const Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Icon(
                                                      Icons.bolt,
                                                      color: Colors.red,
                                                      size: 16,
                                                    ),
                                                    SizedBox(width: 5),
                                                    Text(
                                                      'EMERGENCY',
                                                      style: TextStyle(
                                                        color: Colors.red,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 12,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 18),

                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: currentStatusColor
                                          .withOpacity(0.1),
                                      borderRadius:
                                          BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.circle,
                                          size: 12,
                                          color: currentStatusColor,
                                        ),
                                        const SizedBox(width: 8),
                                        const Text(
                                          'Status',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        const Spacer(),
                                        Text(
                                          status,
                                          style: TextStyle(
                                            color: currentStatusColor,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(height: 14),

                                  _shopDetailRow(
                                    Icons.local_shipping_outlined,
                                    'Delivery Option',
                                    deliveryOption,
                                  ),

                                  if (deliveryOption ==
                                      'Home Delivery') ...[
                                    const SizedBox(height: 10),
                                    _shopDetailRow(
                                      Icons.delivery_dining,
                                      'Delivery Status',
                                      deliveryStatus,
                                    ),
                                  ],

                                  const SizedBox(height: 18),

                                  _shopDetailRow(
                                    Icons.copy,
                                    'Copies',
                                    copies,
                                  ),
                                  const SizedBox(height: 10),
                                  _shopDetailRow(
                                    Icons.palette_outlined,
                                    'Color',
                                    colorMode,
                                  ),
                                  const SizedBox(height: 10),
                                  _shopDetailRow(
                                    Icons.flip,
                                    'Print Side',
                                    printSide,
                                  ),
                                  const SizedBox(height: 10),
                                  _shopDetailRow(
                                    Icons.description_outlined,
                                    'Paper Size',
                                    paperSize,
                                  ),
                                  const SizedBox(height: 10),
                                  _shopDetailRow(
                                    Icons.view_list,
                                    'Page Range',
                                    pageRange,
                                  ),
                                  const SizedBox(height: 10),
                                  _shopDetailRow(
                                    Icons.payment,
                                    'Payment',
                                    paymentMethod,
                                  ),

                                  const SizedBox(height: 16),
                                  const Divider(),
                                  const SizedBox(height: 10),

                                  Row(
                                    children: [
                                      const Text(
                                        'Total Amount',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const Spacer(),
                                      Text(
                                        amount,
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.blue,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 16),

                                 // Home Delivery flow
if (deliveryOption == 'Home Delivery') ...[
  if (status == 'Confirmed' || status == 'Printing')
    statusButton(orderId, status)
  else if (status == 'Ready for Pickup' &&
      deliveryStatus == 'Accepted')
    SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton.icon(
        onPressed: isUpdating
            ? null
            : () => handoverToDeliveryPartner(orderId),
        icon: const Icon(Icons.delivery_dining),
        label: isUpdating
            ? const SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : const Text(
                'Hand Over to Delivery Partner',
                textAlign: TextAlign.center,
              ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    )
  else
    Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        deliveryStatus == 'Handed Over'
            ? 'Documents handed over to delivery partner.'
            : deliveryStatus == 'Delivered'
                ? 'Delivery completed successfully.'
                : deliveryStatus == 'Accepted'
                    ? 'Delivery partner accepted. Waiting for printing to finish.'
                    : deliveryStatus == 'Requested'
                        ? 'Waiting for delivery partner acceptance.'
                        : 'Waiting for delivery process.',
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          color: Colors.blue,
        ),
      ),
    ),
] else ...[
  // Self-Pickup flow
  statusButton(orderId, status),
], 
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
    );
  }

  Widget _shopDetailRow(
    IconData icon,
    String title,
    String value,
  ) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: Colors.grey,
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        const Spacer(),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }
}
