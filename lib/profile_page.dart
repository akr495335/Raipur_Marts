import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:untitled9/admin_panel.dart';
import 'package:untitled9/login_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<DocumentSnapshot<Map<String, dynamic>>>? _userStream;

  @override
  void initState() {
    super.initState();
    final user = _auth.currentUser;
    if (user != null) {
      _userStream = _firestore.collection('users').doc(user.uid).snapshots();
    }
  }

  Future<void> _logout() async {
    await _auth.signOut();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const LoginPage()),
          (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      stream: _userStream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (!snapshot.hasData || !snapshot.data!.exists) {
          return const Center(child: Text("User not found."));
        }

        final userData = snapshot.data!.data()!;
        final bool isAdmin = userData['isAdmin'] ?? false;

        return ListView(
          children: <Widget>[
            UserAccountsDrawerHeader(
              accountName: Text(userData['displayName'] ?? 'User Name'),
              accountEmail: Text(userData['email'] ?? 'No Email'),
              currentAccountPicture: CircleAvatar(
                backgroundImage: NetworkImage(userData['photoURL'] ?? ''),
                child: userData['photoURL'] == null
                    ? Text(userData['displayName']?.substring(0, 1) ?? 'U',
                  style: const TextStyle(fontSize: 40.0))
                    : null,
              ),
            ),

            // Admin Panel Button (conditionally shown)
            if (isAdmin)
              ListTile(
                leading: const Icon(Icons.admin_panel_settings, color: Colors.blue),
                title: const Text('Admin Panel', style: TextStyle(color: Colors.blue)),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AdminPanel()),
                  );
                },
              ),

            // Account Options
            ListTile(
              leading: const Icon(Icons.shopping_bag_outlined),
              title: const Text('Your Orders'),
              trailing: const Icon(Icons.keyboard_arrow_right),
              onTap: () { /* TODO: Navigate to Orders Page */ },
            ),
            ListTile(
              leading: const Icon(Icons.account_balance_wallet_outlined),
              title: const Text('Wallet'),
              trailing: const Icon(Icons.keyboard_arrow_right),
              onTap: () { /* TODO: Navigate to Wallet Page */ },
            ),
            ListTile(
              leading: const Icon(Icons.headset_mic_outlined),
              title: const Text('Returns & Support'),
              trailing: const Icon(Icons.keyboard_arrow_right),
              onTap: () { /* TODO: Navigate to Support Page */ },
            ),
            const Divider(),

            // Settings Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text('Settings', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey)),
            ),
            ListTile(
              leading: const Icon(Icons.notifications_outlined),
              title: const Text('Notifications'),
              trailing: const Icon(Icons.keyboard_arrow_right),
              onTap: () { /* TODO: Navigate to Notification Settings */ },
            ),
            ListTile(
              leading: const Icon(Icons.location_on_outlined),
              title: const Text('Address Management'),
              trailing: const Icon(Icons.keyboard_arrow_right),
              onTap: () { /* TODO: Navigate to Address Management */ },
            ),
            ListTile(
              leading: const Icon(Icons.payment_outlined),
              title: const Text('Payment Methods'),
              trailing: const Icon(Icons.keyboard_arrow_right),
              onTap: () { /* TODO: Navigate to Payment Methods */ },
            ),
            ListTile(
              leading: const Icon(Icons.star_outline),
              title: const Text('Prime Membership'),
              trailing: const Icon(Icons.keyboard_arrow_right),
              onTap: () { /* TODO: Navigate to Prime Membership page */ },
            ),
            ListTile(
              leading: const Icon(Icons.language_outlined),
              title: const Text('Language'),
              trailing: const Icon(Icons.keyboard_arrow_right),
              onTap: () { /* TODO: Navigate to Language Settings */ },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Logout', style: TextStyle(color: Colors.red)),
              onTap: _logout,
            ),
          ],
        );
      },
    );
  }
}
