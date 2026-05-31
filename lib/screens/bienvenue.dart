import 'package:authentification_app/screens/auth_cotroller.dart';
import 'package:authentification_app/screens/login_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';


class BienvenuePage extends StatefulWidget {
  const BienvenuePage({super.key});
static const String pageRoute = 'bienvenue_page';

  @override
  State<BienvenuePage> createState() => _BienvenuePageState();
}

class _BienvenuePageState extends State<BienvenuePage> {
  bool _isPasswordVisible = false;
  final _formKey = GlobalKey<FormState>();
  final _formKey1 = GlobalKey<FormState>();
  final _formKey2 = GlobalKey<FormState>();
  final _formKey3 = GlobalKey<FormState>();
  final _formKey4 = GlobalKey<FormState>();
  final _formKey5 = GlobalKey<FormState>();
  final _formKey6 = GlobalKey<FormState>();
  final AuthController _authController = Get.put(AuthController());

  final TextEditingController _idController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _roleController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  
  String _selectedRole = '  Admin';

  void _signUp() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Compte crée avec succés!')),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    double screenWidth= MediaQuery.of(context).size.width;
    double screenHeight= MediaQuery.of(context).size.height; //adjust to any screen size
    return Scaffold(
      backgroundColor: Color.fromARGB(231, 237, 237, 237),
      body: SafeArea(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
       //   child: Column(
       //     children: [
           child: Row(
                children: [
              
              
              
              
              
                  Container(
                    width: screenWidth * 0.5,
                    height: screenHeight * 1,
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
                          "Ajouter un compte",
                          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                        ),
                        
                        const SizedBox(height: 15),
              
              
              
              
                        Form(
                          key: _formKey1,
                          child: TextFormField(
                            controller: _idController,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              labelText: 'ID',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              prefixIcon: const Icon(Icons.badge),
                            ),
                            validator: (value) {
                              
                             if (value == null || value.trim().isEmpty) {
                             return 'This field is required';
            }            return null;
                            },
                          ),
                        ),
              
              
              
              
              
              
                        const SizedBox(height: 16),
              
              
              
              
              
              
                        TextFormField(
                          controller: _nameController,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            labelText: 'Nom utilisateur',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            prefixIcon: const Icon(Icons.person),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your name';
                            }
                            return null;
                          },
                        ),
              
              
              
              
                        const SizedBox(height: 16),
              
              
              
                         TextFormField(
                          controller: _mobileController,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            labelText: 'Mobile',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            prefixIcon: const Icon(Icons.phone),
                          ),
                          validator: (value) {
                            
                           
                          },
                        ),
              
              
              
              
              
                        const SizedBox(height: 16),
              
              
              
              
              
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
              
              
                       Container(
                        width: 1100.0,
                        decoration: BoxDecoration(
                color: Colors.white,
                  border: Border.all(color: const Color.fromARGB(255, 85, 84, 84), width: 1),
                   borderRadius: BorderRadius.circular(12), // 👈 This rounds the corners
                   ),
                         child: DropdownButton<String>(
                          dropdownColor: Colors.white,
                                       value: _selectedRole,
                                       onChanged: (String? newValue) {
                          setState(() {
                            _selectedRole = newValue!;
                          });
                                       },
                                       items: ['  Admin', '  DISTRICT', '  DTE', '  DPREG', '  DEET', '  DAM', '  DFC']
                            .map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(value: value, child: Text(value));
                                       }).toList(),
                                     ),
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
              
                                 },),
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
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _confirmPasswordController,
                          obscureText: !_isPasswordVisible,
              
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            labelText: 'Confirmer mot de passe',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            prefixIcon: const Icon(Icons.lock),
                            suffixIcon: IconButton( icon: Icon(_isPasswordVisible ? Icons.visibility: Icons.visibility_off),
                            onPressed: (){
                            setState(() {
                                _isPasswordVisible =!_isPasswordVisible;
                              });                          
                              },),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please confirm your password';
                            }
                            if (value != _passwordController.text) {
                              return 'Passwords do not match';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
              
              
              
                        SizedBox(
                          width: double.infinity,
                          child: 
                          
                          
                          
                          SizedBox(
                            height: 40.0,
                            child: ElevatedButton(
                               style: ElevatedButton.styleFrom(
                                backgroundColor:  const Color.fromARGB(255, 250, 130, 26), // ← Change this to your desired color
                              ),
                              onPressed: (){
                             if (_passwordController.text == _confirmPasswordController.text) {
                            _authController.registerUser(
                              int.parse(_idController.text),
                              _nameController.text, _emailController.text, _mobileController.text, _passwordController.text, _selectedRole);
                                                    }
                                                  
                                                    setState((){
                   CollectionReference collRef = FirebaseFirestore.instance.collection('Users');
                  collRef.add({
                 'id': _idController.text,
                 'name': _nameController.text,
                 'mobile': _mobileController.text,
                 'email': _emailController.text,
                 'role' : _selectedRole,
              });
               });
                ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Compte cree avec succes!')),
      );
                            }, 
                            child: Text('S\'inscrire',
                            style: TextStyle(
                               color:  const Color.fromARGB(255, 19, 9, 70),
                               fontSize: 20.0,
                            ),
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
              
              
                    Text('Bienvenue Admin !',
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
           // ],
        //  ),
        ),
      ),
    );
  }
}