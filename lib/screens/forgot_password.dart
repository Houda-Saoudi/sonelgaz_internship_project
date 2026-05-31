import 'package:authentification_app/screens/login_page.dart';
import 'package:flutter/material.dart';


class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});
  static const String pageRoute ='forgot_password_page' ;

  @override
  _ForgotPasswordPageState createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();

  void _resetPassword() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password reset link sent to email!')),
      );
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
            child:Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Mot de passe oublié?",
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Entrez votre email pour recevoir un lien de réinitialisation.",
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
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 40.0,
                      child: ElevatedButton(
                        onPressed: _resetPassword,
                        style: ElevatedButton.styleFrom(
                          backgroundColor:  const Color.fromARGB(255, 250, 130, 26),
                          
                          
                          
                        ),
                        child:
                            const Text('Envoyer', style: TextStyle(fontSize: 18,
                            color: const Color.fromARGB(255, 19, 9, 70))),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const LoginPage()),
                          );
                        },
                        child: MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: const Text(
                            "Revenir a la page de connexion",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: const Color.fromARGB(255, 19, 9, 70),
                            ),
                          ),
                        ),
                      ),
                    ),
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