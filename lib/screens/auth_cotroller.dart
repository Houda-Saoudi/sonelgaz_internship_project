import 'package:authentification_app/screens/admin_page.dart';
import 'package:authentification_app/screens/dam_page.dart';
import 'package:authentification_app/screens/deet_page.dart';
import 'package:authentification_app/screens/default_page.dart';
import 'package:authentification_app/screens/dfc_page.dart';
import 'package:authentification_app/screens/district_page.dart';
import 'package:authentification_app/screens/dpreg_page.dart';
import 'package:authentification_app/screens/dte_page.dart';
import 'package:authentification_app/screens/login_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Register User
  Future<void> registerUser(
      int id, String name, String email, String mobile, String password, String role) async {
    try {
      UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(email: email, password: password);

      String uid = userCredential.user!.uid;

      await _firestore.collection('Users').doc(uid).set({
        'name': name,
        'email': email,
        'mobile': mobile,
        'role': role,
        'id': id,
      });

      print('User registered successfully');
      navigateToRolePage(role);
    } catch (e) {
      print('Error: $e');
    }
  }

  // Login User
  Future<void> loginUser(String name, String password) async {
    try {
      QuerySnapshot querySnapshot = await _firestore
          .collection('Users')
          .where('name', isEqualTo: name)
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        String email = querySnapshot.docs.first.get('email');

        await _auth.signInWithEmailAndPassword(email: email, password: password);
        String role = querySnapshot.docs.first.get('role');

        navigateToRolePage(role);
      } else {
        print('User not found');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  // Logout
  Future<void> logout() async {
    await _auth.signOut();
    Get.offAll(() => LoginPage());
  }

  // Navigate to role-specific page
  void navigateToRolePage(String role) {
    switch (role) {
      case '  Admin':
        Get.offAll(() => AdminPage());
        break;
      case '  DISTRICT':
        Get.offAll(() => DistrictPage());
        break;
      case '  DTE':
        Get.offAll(() => DtePage());
        break;
      case '  DPREG':
        Get.offAll(() => DpregPage());
        break;
      case '  DEET':
        Get.offAll(() => DeetPage());
        break;
      case '  DFC':
        Get.offAll(() => DfcPage());
        break;
      case '  DAM':
        Get.offAll(() => DamPage());
        break;
      default:
        Get.offAll(() => DefaultPage());
    }
  }
}
