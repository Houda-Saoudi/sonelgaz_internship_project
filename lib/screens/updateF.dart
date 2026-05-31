import 'package:authentification_app/screens/auth_cotroller.dart';
import 'package:authentification_app/screens/district_page.dart';
import 'package:authentification_app/widgets/my_button.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class UpdateF extends StatefulWidget {
  const UpdateF({
    required this.type,
    required this.titre,
    required this.description,
    required this.status,
    required this.affaire,
    });
    final String type;
    final String titre;
    final String description;
    final String status;
    final String affaire;

  @override
  State<UpdateF> createState() => _UpdateFState();
}

class _UpdateFState extends State<UpdateF> {
  // Declare TextEditingControllers here
  final TextEditingController typeController = TextEditingController();
  final TextEditingController titreController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController statusController = TextEditingController();
  final TextEditingController idController = TextEditingController();



  @override
  void initState() {
    typeController.text = widget.type;
    titreController.text = widget.titre;
    descriptionController.text = widget.description;
    statusController.text = widget.status;
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      backgroundColor: const Color.fromARGB(231, 237, 237, 237),
      body: SafeArea(
        child: SingleChildScrollView(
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
                child: Padding(
                  padding: const EdgeInsets.only(top: 30.0),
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
                          child: Text('Modifier affaire',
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
      child: DropdownButtonFormField<String>(
        value: typeController.text.isNotEmpty ? typeController.text : null,
        onChanged: (String? newValue) {
          if (newValue != null) {
            typeController.text = newValue;
          }
        },
        items: ['Réclamation', 'Remède à des chutes de tension', 'Amélioration du réseau']
            .map((status) => DropdownMenuItem(
                  value: status,
                  child: Text(status),
                ))
            .toList(),
        decoration: InputDecoration(
          labelText: 'Type',
          hintText: '(Réclamation, Remède à des chutes de tension, Amélioration du réseau)',
          contentPadding: EdgeInsets.symmetric(
            vertical: 10.0,
            horizontal: 20.0,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(15)),
          ),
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
                          
                          
                          
                          
                          
                          
                          
                          
                          
                          
                          
                          
                          
                          
                          
                          
                          
                          
                          
                          
                          
                          
                         Padding(
                          padding: const EdgeInsets.all(30.0),
                          child: Center(
                            child: SizedBox(
                              width: 1100.0,
                              child: TextField(
                                 controller: titreController,
                            onChanged: (value) {
                                            },
                                            decoration: InputDecoration(
                                              labelText: 'Titre',
                                              hintText: 'entrer le titre',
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
                          
                          
                          
                          
                          
                          
                          
                        Padding(
                          padding: const EdgeInsets.all(30.0),
                          child: Center(
                            child: SizedBox(
                              width: 1100.0,
                              child: TextField(
                                controller: descriptionController,
                            onChanged: (value) {
                                            },
                                            decoration: InputDecoration(
                                              labelText: 'Description',
                                              hintText: 'entrer la description',
                                               contentPadding: EdgeInsets.symmetric(
                             vertical: 70.0,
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
                          
                          
                          
                          
                          
                          
                          
                          
                        
                          Padding(
  padding: const EdgeInsets.all(30.0),
  child: Center(
    child: SizedBox(
      width: 1100.0,
      child: DropdownButtonFormField<String>(
        value: statusController.text.isNotEmpty ? statusController.text : null,
        onChanged: (String? newValue) {
          if (newValue != null) {
            statusController.text = newValue;
          }
        },
        items: ['En attente', 'En cours', 'Terminé']
            .map((status) => DropdownMenuItem(
                  value: status,
                  child: Text(status),
                ))
            .toList(),
        decoration: InputDecoration(
          labelText: 'Status',
          hintText: '(En cours, En attente, Terminé)',
          contentPadding: EdgeInsets.symmetric(
            vertical: 10.0,
            horizontal: 20.0,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(15)),
          ),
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
                        
                          
                          
                          
                          
                          
                          
                          
                      ],
                    ),
                  ),
                ),
              ),
               Center(child: MyButton(color: Color(0xFF060030), title: 'Modifier', 
               onPressed: (){
                 
                  Navigator.pop(context);
                var collection = FirebaseFirestore.instance.collection('Affaire');

String newStatus = statusController.text.trim();

Map<String, dynamic> updateData = {
  'type': typeController.text,
  'titre': titreController.text,
  'description': descriptionController.text,
  'status': newStatus,
};

// Add completedAt timestamp only if status is "terminé"
if (newStatus == 'Terminé') {
  updateData['date_fin_aff'] = Timestamp.now();
}

collection.doc(widget.affaire).update(updateData);

                
        
               }, colortext: Colors.white)),
        
            ],
          ),
        ),
      ),
    );
  }
}