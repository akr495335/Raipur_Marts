import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sms_autofill/sms_autofill.dart';
import 'package:untitled9/main_screen.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _phoneController = TextEditingController();
  String _otpCode = '';
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  bool _isOtpSent = false;
  String _verificationId = '';

  @override
  void initState() {
    super.initState();
    _listenForSms();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    SmsAutoFill().unregisterListener();
    super.dispose();
  }

  void _listenForSms() async {
    await SmsAutoFill().listenForCode();
  }

  Future<void> _setupUser(User user) async {
    final userDoc = _firestore.collection('users').doc(user.uid);
    final snapshot = await userDoc.get();

    if (!snapshot.exists) {
      await userDoc.set({
        'uid': user.uid,
        'email': user.email,
        'displayName': user.displayName,
        'photoURL': user.photoURL,
        'isAdmin': false, // Default to not being an admin
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
  }

  void _navigateToHome() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const MainScreen()),
    );
  }

  Future<void> _sendOtp() async {
    final String phoneNumber = '+91${_phoneController.text.trim()}';
    await _auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: (PhoneAuthCredential credential) async {
        final userCredential = await _auth.signInWithCredential(credential);
        if (userCredential.user != null) {
          await _setupUser(userCredential.user!);
          _navigateToHome();
        }
      },
      verificationFailed: (FirebaseAuthException e) {
        // Handle error
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message ?? 'Verification failed')));
      },
      codeSent: (String verificationId, int? resendToken) {
        setState(() {
          _isOtpSent = true;
          _verificationId = verificationId;
        });
      },
      codeAutoRetrievalTimeout: (String verificationId) {},
    );
  }

  Future<void> _verifyOtp() async {
    final credential = PhoneAuthProvider.credential(
      verificationId: _verificationId,
      smsCode: _otpCode,
    );
    try {
      final userCredential = await _auth.signInWithCredential(credential);
      if (userCredential.user != null) {
        await _setupUser(userCredential.user!);
        _navigateToHome();
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Invalid OTP')));
    }
  }

  Future<void> _signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        // The user canceled the sign-in
        return;
      }
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      final userCredential = await _auth.signInWithCredential(credential);
      if (userCredential.user != null) {
        await _setupUser(userCredential.user!);
        _navigateToHome();
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Google Sign-In failed')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(flex: 2, child: Container(decoration: const BoxDecoration(image: DecorationImage(image: AssetImage("assets/images/welcome_background.png"), fit: BoxFit.cover)))),
          Expanded(
            flex: 2,
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: AutofillGroup(
                  child: Column(
                    children: [
                      if (!_isOtpSent) _buildPhoneInputSection() else _buildOtpInputSection(),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: _signInWithGoogle,
                        child: const Text('Sign in with Google'),
                      ),
                      const SizedBox(height: 20),
                      TextButton(onPressed: _navigateToHome, child: const Text('Skip for now')),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhoneInputSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(controller: _phoneController, keyboardType: TextInputType.phone, autofillHints: const [AutofillHints.telephoneNumber], inputFormatters: [FilteringTextInputFormatter.digitsOnly], decoration: const InputDecoration(labelText: 'Mobile Number', prefixText: '+91 ', border: OutlineInputBorder())),
        const SizedBox(height: 20),
        ElevatedButton(onPressed: _sendOtp, child: const Text('Send OTP')),
      ],
    );
  }

  Widget _buildOtpInputSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFieldPinAutoFill(decoration: const InputDecoration(labelText: 'Enter OTP', border: OutlineInputBorder()), codeLength: 6, onCodeChanged: (code) {
          setState(() {
            _otpCode = code;
          });
          if (code.length == 6) { _verifyOtp(); }
        }),
        const SizedBox(height: 20),
        ElevatedButton(onPressed: _verifyOtp, child: const Text('Verify & Login')),
        TextButton(onPressed: () => setState(() => _isOtpSent = false), child: const Text('Change Number?'))
      ],
    );
  }
}
