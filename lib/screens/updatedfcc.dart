import 'package:authentification_app/screens/auth_cotroller.dart';
import 'package:authentification_app/screens/district_page.dart';
import 'package:authentification_app/screens/dte_page.dart';
import 'package:authentification_app/widgets/my_button.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Updatedfcc extends StatefulWidget {
  const Updatedfcc({

    required this.nom,
    required this.paiement,
    required this.paye,
    });
    final String nom;
    final String paiement;
    final String paye;

  @override
  State<Updatedfcc> createState() => _UpdatedfccState();
}

class _UpdatedfccState extends State<Updatedfcc> {
  // Declare TextEditingControllers here
  final TextEditingController nomController = TextEditingController();
  final TextEditingController paiementController = TextEditingController();
  final TextEditingController idController = TextEditingController();



  @override
  void initState() {
    nomController.text = widget.nom;
    paiementController.text = widget.paiement;
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      backgroundColor: const Color.fromARGB(231, 237, 237, 237),
       
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(
              width: double.infinity,
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: SizedBox(  
              ),
            ),
            Center(
              child: Container(
                width: 1200.0,
                height: 650.0,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    width: 1.5,
                    color: const Color.fromARGB(255, 250, 130, 26),
                  ),
                  borderRadius: BorderRadius.circular(10),
                ), 
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(30.0),
                      child: Text('Modifier paye',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 30.0,
                        
                      ),
                      ),
                    ),





                    Padding(
                      padding: const EdgeInsets.all(30.0),
                      child: Center(
                        child: SizedBox(
                          width: 1100.0,
                          child: TextField(
                             controller: nomController,
                        onChanged: (value) {
                                        },
                                        decoration: InputDecoration(
                                          labelText: 'Nom',
                                          hintText: 'entrer le nom d\'entreprise',
                                           contentPadding: EdgeInsets.symmetric(
                         vertical: 10.0,
                         horizontal: 20.0,
                                           ),
                                           border: OutlineInputBorder(
                           borderRadius: BorderRadius.all(
                         Radius.circular(15),
                                           )),
                                           enabledBorder: OutlineInputBorder(
                         borderSide: BorderSide(
                          color: Color(0xE7C9C9C9),
                           width: 1,
                           
                        ),
                                           ),
                                           focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: const Color(0xFF060030),
                        ),
                                           ),
                                        ),
                                      ),   
                        ),
                      ),
                    ),






















                     






                   







                    
                      Center(
                        child: SizedBox(
                          width: 1100.0,
                          child: TextField(
                                
                                  controller: paiementController,
                                  decoration: InputDecoration(
                                              labelText: 'paiement',
                                              hintText: '00.0DA',
                                               contentPadding: EdgeInsets.symmetric(
                             vertical: 10.0,
                             horizontal: 20.0,
                                               ),
                                               border: OutlineInputBorder(
                               borderRadius: BorderRadius.all(
                             Radius.circular(15),
                                               )),
                                               enabledBorder: OutlineInputBorder(
                             borderSide: BorderSide(
                              color: Color(0xE7C9C9C9),
                               width: 1,
                               
                            ),
                                               ),
                                               focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: const Color(0xFF060030),
                            ),
                                               ),
                                            ),
                                ),
                        ),
                      ),
                    







                  ],
                ),
              ),
            ),
             Center(child: MyButton(color: Color(0xFF060030), title: 'Modifier', 
             onPressed: (){
               
                Navigator.pop(context);
              var collection = FirebaseFirestore.instance.collection('Entreprise');
              collection.doc(widget.paye).update({
                'nom': nomController.text,
                'paiement': paiementController.text,
              }
               
              );
              

             }, colortext: Colors.white)),

          ],
        ),
      ),
    );
  }
}