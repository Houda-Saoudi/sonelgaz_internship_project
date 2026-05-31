import 'package:authentification_app/screens/admin_page.dart';
import 'package:authentification_app/screens/auth_cotroller.dart';
import 'package:authentification_app/screens/bienvenue.dart';
import 'package:authentification_app/screens/dam_page.dart';
import 'package:authentification_app/screens/deet_page.dart';
import 'package:authentification_app/screens/dfc_page.dart';
import 'package:authentification_app/screens/district_page.dart';
import 'package:authentification_app/screens/dpreg_page.dart';
import 'package:authentification_app/screens/dte_page.dart';
import 'package:authentification_app/screens/forgot_password.dart';
import 'package:authentification_app/screens/signup_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';



class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
 static const String pageRoute ='login_page' ;

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isPasswordVisible = false;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  void _login() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login Successful')),
      );
    }
  }

  Future<void> loginUser() async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      User? user = userCredential.user;

      if (user != null) {
        // Fetch the user role from Firestore
        DocumentSnapshot userDoc = await FirebaseFirestore.instance
            .collection('Users')
            .doc(user.uid)
            .get();

        if (userDoc.exists) {
          String role = userDoc['role'];
          navigateToRoleScreen(role);
        } else {
          Get.snackbar('Error', 'User role not found!');
        }
      }
    } on FirebaseAuthException catch (e) {
      Get.snackbar('Login Failed', e.message ?? 'An error occurred');
    }
  }

  void navigateToRoleScreen(String role) {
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
      // Add other role-based screens here
      default:
        Get.snackbar('Error', 'Unknown role');
    }
  }


  @override
  Widget build(BuildContext context) {
     double screenWidth= MediaQuery.of(context).size.width;
    double screenHeight= MediaQuery.of(context).size.height; //adjust to any screen size
    return Scaffold(
      backgroundColor: Color.fromARGB(231, 237, 237, 237),
      body: Row(
        children: [
          Container(
            width: screenWidth * 0.5,
            height: screenHeight,
            child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Bienvenue!",
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Connectez-vous pour continuer",
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                    const SizedBox(height: 32),
                    TextFormField(
                      controller: _emailController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        labelText: 'Email',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: const Icon(Icons.email),
                      ),
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        if (!RegExp(r'^[a-zA-Z0-9_.+-]+@[a-zA-Z0-9-]+\.[a-zA-Z0-9-.]+$')
                            .hasMatch(value)) {
                          return 'Enter a valid email';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      
                      controller: _passwordController,
                      obscureText: !_isPasswordVisible,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        labelText: 'Mot de passe',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: const Icon(Icons.lock),
                        suffixIcon: IconButton( icon: Icon(_isPasswordVisible ? Icons.visibility: Icons.visibility_off),
                        onPressed: (){
                          setState(() {
                            _isPasswordVisible =!_isPasswordVisible;
                          });
                        } ,)
                      ),
                      
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        if (value.length < 8) {
                          return 'Password must be at least 8 characters';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>const ForgotPasswordPage()),
                          );
                        },
                        child: const Text("Mot de passe oublié?",
                        style: TextStyle(
                             color: const Color.fromARGB(255, 19, 9, 70),
                          
                        ),),
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 40.0,
                      child: ElevatedButton(
                  onPressed: loginUser,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:   const Color.fromARGB(255, 250, 130, 26), // ← Change this to your desired color
                    
                    
                  ),
                  child: Text('Se connecter',
                 style: TextStyle(
              
                               color: const Color.fromARGB(255, 19, 9, 70),
                               fontSize: 20.0,
                            
                 ), 
                 ),
                    ),
                  ),
                    const SizedBox(height: 20),
                   
                  ],
                ),
              ),
            ),
          ),
        ),














         Container(
            width: screenWidth * 0.5,
            height: screenHeight,
           color: const Color.fromARGB(255, 250, 130, 26),
            child: Column(
              children: [





                      


                SizedBox(
                  height: 150.0,
                ),

            
            Container(
              width: 120.0,
              height: 120.0,
              decoration: BoxDecoration(
                shape: BoxShape.circle, // Make it circular
                image: DecorationImage(image: AssetImage('images/sonelgaz.jpg'),
                fit: BoxFit.cover,
                ),
              ),
              
            ),
  
           

              SizedBox(
                height: 40.0,
              ),


             Text('Bienvenue sur la plateforme',
             style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 28.0,
        
             ),),
             





           Text('Travaillez efficacement, partagez facilement',
           style: TextStyle(
            fontSize: 18.0,
    
           ),),
                                                 
          
            Text('et suivez vos projets en temps réel.',
            style: TextStyle(
            fontSize: 18.0,
    
           ),
            ),
            Text('Une solution locale pour une coordination optimale',
            style: TextStyle(
            fontSize: 18.0,
    
           ),
            ),

            Text('entre les services.',
            style: TextStyle(
            fontSize: 18.0,
    
           ),
            ),
              

             

             

              ],
            ),
          ),







          
        ],
      ),
    );
  }
}