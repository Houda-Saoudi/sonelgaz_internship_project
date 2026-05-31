import 'package:authentification_app/screens/deet_page.dart';
import 'package:authentification_app/widgets/my_button.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class CreerChTr extends StatefulWidget {
  const CreerChTr({super.key});

static const pageRoute = 'creer_ch_tr';

  @override
  State<CreerChTr> createState() => _CreerChTrState();
}

class _CreerChTrState extends State<CreerChTr> {
  // Declare TextEditingControllers here
  final TextEditingController titreController = TextEditingController();
  final TextEditingController localisationController = TextEditingController();
  final TextEditingController chefController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController statusController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(231, 237, 237, 237),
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
                child: FloatingActionButton.extended(
                      onPressed: (){
                        setState(() {
                          
                        });
                      },
                      icon: const Icon(Icons.add,
                      color: Colors.white,
                      ),
                       label: const Text('Créer chemise travaux',
                       style: TextStyle(
                        color: Colors.white,
                       ),
                       ),
                       backgroundColor: const Color(0xFF060030),
                       ),
              ),
            ),
            Center(
              child: Container(
                width: 1200.0,
                height: 1100.0,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    width: 1.5,
                    color: const Color(0xE7C9C9C9),
                  ),
                  borderRadius: BorderRadius.circular(10),
                ), 
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                     //1st child
                    Padding(
                      padding: const EdgeInsets.all(30.0),
                      child: Text('Nouvelle chemise travaux',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 30.0,
                        
                      ),
                      ),
                    ),




                       //2nd child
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
                            controller: localisationController,
                        onChanged: (value) {
                                        },
                                        decoration: InputDecoration(
                                          labelText: 'Localisation',
                                          hintText: 'entrer la localisation du projet',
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
                            controller: chefController,
                        onChanged: (value) {
                                        },
                                        decoration: InputDecoration(
                                          labelText: 'Chef de projet',
                                          hintText: 'entrer le nom du chef de projet',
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
                                          hintText: 'rédiger votre dossier',
                                           contentPadding: EdgeInsets.symmetric(
                         vertical: 170.0,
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
                            controller: statusController,
                        onChanged: (value) {
                                        },
                                        decoration: InputDecoration(
                                          labelText: 'Status',
                                          hintText: '(En cours, En attente, Termine )',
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

                    
                      
                    







                  ],
                ),
              ),
            ),
             Row(
              mainAxisAlignment: MainAxisAlignment.center,
               children: [
            
                 MyButton(color: Color(0xFF060030), title: 'Sauvegarder',
                  onPressed: (){
                     setState((){
                      Navigator.pushNamed(context, DeetPage.pageRoute);
                   CollectionReference collRef = FirebaseFirestore.instance.collection('ChemiseTravaux');
                  collRef.add({
                 'titre': titreController.text,
                 'localisation': localisationController.text,
                 'chef': chefController.text,
                 'description': descriptionController.text,
                 'status': statusController.text,
              });
               });
                  }, colortext: Colors.white),
              ],
             ),
          ],
        ),
      ),
    );
  }
}