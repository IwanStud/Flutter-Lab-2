
import 'package:flutter/material.dart';
import 'package:barcode_widget/barcode_widget.dart';

// Membership screen for MakanLah customers
class MembershipScreen extends StatelessWidget {
  const MembershipScreen({super.key});

  // Sample membership information
  final String memberName = 'MakanLah Member';
  final String memberId = 'ML20260001';
  final int rewardPoints = 120;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9F2),

      appBar: AppBar(
        title: const Text(
          'My Membership',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFFF8C00),
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Membership profile header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFFFA726),
                    Color(0xFFF57C00),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 35,
                    backgroundColor: Color(0xFFFFC107),
                    child: Text(
                      'M',
                      style: TextStyle(
                        fontSize: 32,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Display member name
                  Text(
                    memberName,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 5),

                  // Display membership ID
                  Text(
                    'Member ID: $memberId',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            // Membership card with barcode
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.card_membership,
                        color: Color(0xFFB71C1C),
                      ),
                      SizedBox(width: 8),
                      Text(
                        'MakanLah Membership Card',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Display current reward points
                  const Text(
                    'MY REWARD POINTS',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    '$rewardPoints Points',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFB71C1C),
                    ),
                  ),

                  const Divider(height: 30),

                  // Display the membership barcode
                  BarcodeWidget(
                    barcode: Barcode.code128(),
                    data: memberId,
                    width: 280,
                    height: 85,
                    drawText: false,
                    backgroundColor: Colors.white,
                  ),

                  const SizedBox(height: 10),

                  // Display membership ID below barcode
                  Text(
                    memberId,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Present this barcode when making a purchase.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            // Membership options
            const Text(
              'Membership Services',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            // Rewards option
            Card(
              color: Colors.white,
              child: const ListTile(
                leading: Icon(
                  Icons.card_giftcard,
                  color: Color(0xFFB71C1C),
                ),
                title: Text('My Rewards'),
                subtitle: Text('View your membership rewards'),
                trailing: Icon(Icons.chevron_right),
              ),
            ),

            // Transaction history option
            Card(
              color: Colors.white,
              child: const ListTile(
                leading: Icon(
                  Icons.history,
                  color: Color(0xFFB71C1C),
                ),
                title: Text('Transaction History'),
                subtitle: Text('View your previous orders'),
                trailing: Icon(Icons.chevron_right),
              ),
            ),

            // Account option
            Card(
              color: Colors.white,
              child: const ListTile(
                leading: Icon(
                  Icons.person_outline,
                  color: Color(0xFFB71C1C),
                ),
                title: Text('My Account'),
                subtitle: Text('Membership profile information'),
                trailing: Icon(Icons.chevron_right),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
