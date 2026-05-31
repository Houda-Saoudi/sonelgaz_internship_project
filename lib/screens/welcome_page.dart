
import 'package:authentification_app/screens/dte_page.dart';
import 'package:authentification_app/widgets/my_button.dart';
import 'package:authentification_app/screens/dam_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});
 static const String pageRoute = 'welcome_page';
  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {

    SizedBox enterEmail(){
           return  SizedBox(
            width: 500.0,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 440.0),
                  child: Text('Email:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18.0,
                  ),),
                ),
                TextField(
                  onChanged: (value) {
                    email = value;
                  },
                  decoration: InputDecoration(
                    hintText: 'enter email',
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 10.0,
                     horizontal: 20.0,
                    ),
                     border: OutlineInputBorder(
                         borderRadius: BorderRadius.all(
                       Radius.circular(10),
                     )),
                     enabledBorder: OutlineInputBorder(
                       borderSide: BorderSide(
                         color: const Color(0xE7C9C9C9),
                         width: 1,
                       ),
                     ),
                     focusedBorder: OutlineInputBorder(
                       borderSide: BorderSide(
                         color: const Color(0xFF060030),
                         width: 1.5,
                       ),
                     ),
                  ),
                ),
              ],
            ));
            }

       SizedBox enterPassword(){
            return SizedBox(
              width: 500.0,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 405.0),
                    child: Text('Password:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18.0,
                    ),),
                  ),
                  TextField(
                    obscureText: true,
                    onChanged: (value) {
                      password = value;
                    },
                    decoration: InputDecoration(
                      hintText: 'enter password',
                       contentPadding: EdgeInsets.symmetric(
                         vertical: 10.0,
                         horizontal: 20.0,
                       ),
                       border: OutlineInputBorder(
                           borderRadius: BorderRadius.all(
                         Radius.circular(10),
                       )),
                       enabledBorder: OutlineInputBorder(
                         borderSide: BorderSide(
                           color: const Color(0xE7C9C9C9),
                           width: 1,
                        ),
                       ),
                       focusedBorder: OutlineInputBorder(
                         borderSide: BorderSide(
                           color: const Color(0xFF060030),
                           width: 1.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
 final _auth = FirebaseAuth.instance;
  late String email;
  late String password;
   int sc = 0;
  @override
  Widget build(BuildContext context) {
    double screenWidth= MediaQuery.of(context).size.width;
    double screenHeight= MediaQuery.of(context).size.height; //adjust to any screen size
    return Scaffold(
      backgroundColor: Colors.white,
      body: Row(
        children: [

          





          Container(
              width: screenWidth * 0.5,
              height: screenHeight,
            decoration: BoxDecoration(
                      color: Colors.white,
                    ), 
            child: Container(
              width: 300.0,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 255, 255),
              //  border: Border.all(
                //  width: 1.5,
                 //   color: const Color(0xE7C9C9C9),
               // ),
              ),




              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
              
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15.0),
                    child: SizedBox(
                      width: 500.0,
                      child: CupertinoSlidingSegmentedControl(
                        groupValue: sc,
                        children: const {
                        0: Text('Sign in'),
                        1: Text('Register'),
                      
                      }, onValueChanged: (value){
                        setState(() {
                          sc = value!;
                        });
                      }),
                      
                    ),
                  ),


                  
                 Column(
                      children: [
                           if (sc == 0) ...[
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 30.0, horizontal: 15.0),
                        child: enterEmail(),
                      ),
                      const SizedBox(height: 15.0),
                      enterPassword(),
                      MyButton(
                        colortext: const Color.fromARGB(255, 255, 255, 255),
                    color: Color(0xFF060030),
                   //   color: Colors.cyan,
                    title: 'sign in',
                    onPressed: () async {
                         try {
                       final user = await _auth.signInWithEmailAndPassword(email: email, password: password);
                       if (user != null) {
                                 Navigator.pushNamed(context, DtePage.pageRoute);}
                        } catch (e) {
                             print(e);
                    }
                    },
                  ),
                    ] else if (sc == 1) ...[
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 30.0, horizontal: 15.0),
                        child: enterEmail(),
                      ),
                      const SizedBox(height: 15.0),
                      enterPassword(),
                        MyButton(
                          colortext: const Color.fromARGB(255, 255, 255, 255),
                    color: Color(0XFF060030),
                   //   color: Colors.cyan,
                    title: 'register',
                    onPressed: () async {
                    try {
                      final newUser = await _auth.createUserWithEmailAndPassword(email: email, password: password);
                        Navigator.pushNamed(context, DtePage.pageRoute);
                    } catch(e) {
                      print(e);
                    }
                    },
                  ),
                      ]
                 ]
                  ),
                
                ],
              ),
            ),
          ),



          Container(
            width: screenWidth *0.5,
            height: screenHeight,
            decoration: BoxDecoration(
              color: Color.fromARGB(231, 237, 237, 237),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                 Text('Welcome to SG'),
                 Text('jkgkjgjjdjfjknnjkhjhfhsersxeawaefghjlkmjukjgdfxcj'),
                 Text('jkhkugywsweaexcvyujmlkpiuuitytrsecvhguddghjjnjkhygcexdd'),
              ],
            ),

          ),
        ],
      ),
    );
  }
}

