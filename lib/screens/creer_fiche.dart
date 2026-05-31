import 'package:authentification_app/screens/auth_cotroller.dart';
import 'package:authentification_app/widgets/my_button.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'district_page.dart';

class CreerFiche extends StatefulWidget {
  const CreerFiche({super.key});
 static const pageRoute = 'creer_fiche';
  @override
  State<CreerFiche> createState() => _CreerFicheState();
}

class _CreerFicheState extends State<CreerFiche> {
  // Declare TextEditingControllers here
  final TextEditingController titreController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController statusController = TextEditingController();
  final TextEditingController idController = TextEditingController();
  @override
 void initState() {
    super.initState();
    _fetchNextId(); // Fetch the next available ID when screen loads
  }

  /// Fetch the last stored ID and increment it
  
    Future<void> _fetchNextId() async {
  FirebaseFirestore db = FirebaseFirestore.instance;

  QuerySnapshot snapshot = await db
      .collection('FicheTechnique')
      .orderBy('id', descending: true)
      .limit(1)
      .get();

  int nextId = 1;

  if (snapshot.docs.isNotEmpty) {
    final dynamic lastId = snapshot.docs.first['id'];
    nextId = (lastId is int) ? lastId + 1 : int.tryParse(lastId.toString())! + 1;
  }

  setState(() {
    idController.text = nextId.toString(); // keep as string for UI
  });
}

  /// Save new Affaire with auto-incremented ID
  void _saveAffaire() async {
    FirebaseFirestore db = FirebaseFirestore.instance;
    int newId = int.parse(idController.text); // Get the new incremented ID

    await db.collection('FicheTechnique').add({
      'id': newId, // Save the auto-incremented ID
      'titre': titreController.text,
      'description': descriptionController.text,
      'status': statusController.text,
    });

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Affaire ajoutée avec succes")),
    );

    // Clear fields for the next entry
    titreController.clear();
    descriptionController.clear();
    statusController.clear();

    _fetchNextId(); // Get the next available ID
  }




  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(231, 237, 237, 237),
      appBar: AppBar(
        toolbarHeight: 60.0,

        leading: IconButton(onPressed: (){
          Navigator.pushNamed(context, DistrictPage.pageRoute);
        }, icon: Icon(Icons.arrow_back),
        iconSize: 32.0,
        color: Colors.white,),
        title: Text(
          'DISTRICT',
          style: TextStyle(
            fontSize: 27.0,
            color: Colors.white,
          ),
        ),
        backgroundColor: Color(0xFF060030),
        // Color.fromARGB(231, 197, 197, 197),
        // const Color.fromARGB(255, 250, 130, 26),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(
              width: double.infinity,
              height: 60.0,
            ),
           
            Center(
              child: Container(
                width: 1200.0,
                height: 420.0,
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

                     //1st child
                    Padding(
                      padding: const EdgeInsets.all(30.0),
                      child: Text('Nouvelle fiche technique',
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
                            controller: idController,
                            readOnly: true, // Make ID field read-only
                            decoration: const InputDecoration(
                              labelText: 'ID (Auto-incremented)',
                              contentPadding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(15)),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Color(0xE7C9C9C9), width: 1),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Color(0xFF060030)),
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
                                          hintText: 'rédiger votre fiche technique',
                                          
                                           contentPadding: EdgeInsets.symmetric(
                         vertical: 50.0,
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
                      Navigator.pushNamed(context, DistrictPage.pageRoute);
                   CollectionReference collRef = FirebaseFirestore.instance.collection('FicheTechnique');
                  collRef.add({
                 'titre': titreController.text,
                  'id': int.parse(idController.text), 
                 'description': descriptionController.text,
                 'status': statusController.text,
              });
               });
                  }, 
                  colortext: Colors.white),
              
            
                  MyButton(color: Color(0xFF060030), title: 'Telecharger en PDF', onPressed: (){}, colortext: Colors.white),
              ],
             ),
          ],
        ),
      ),
    );
  }
}
