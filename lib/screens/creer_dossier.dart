import 'package:authentification_app/widgets/my_button.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'dfc_page.dart';

class CreerDossierPaiement extends StatefulWidget {
  const CreerDossierPaiement({super.key});
static const String pageRoute = 'creer_dossier';

  @override
  State<CreerDossierPaiement> createState() => _CreerDossierPaiementState();
}

class _CreerDossierPaiementState extends State<CreerDossierPaiement> {
  // Declare TextEditingControllers here
  final TextEditingController paiementController = TextEditingController();
  final TextEditingController nomController = TextEditingController();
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
      .collection('Entreprise')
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

    await db.collection('Entreprise').add({
      'id': newId, // Save the auto-incremented ID
      'nom': nomController.text,
      'paiement': paiementController.text,
       'ispaye': false,
    });

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Entreprise ajoutée avec succes")),
    );

    // Clear fields for the next entry
    nomController.clear();
    paiementController.clear();

    _fetchNextId(); // Get the next available ID
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(231, 237, 237, 237),
      appBar: AppBar(
        toolbarHeight: 60.0,

        leading: IconButton(onPressed: (){
          Navigator.pushNamed(context, DfcPage.pageRoute);
        }, icon: Icon(Icons.arrow_back),
        iconSize: 32.0,
        color: Colors.white,),
        title: Text(
          'DFC',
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
            ),
            
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 50.0),
                child: Container(
                  width: 1200.0,
                  height: 470.0,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      width: 1.5,
                      color: const Color.fromARGB(
                                          255, 250, 130, 26),
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ), 
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(30.0),
                        child: Text('Nouveau dossier de paiement',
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
                              controller: nomController,
                          onChanged: (value) {
                                          },
                                          decoration: InputDecoration(
                                            labelText: 'Nom',
                                            hintText: 'entrer le nom de l\'entreprise',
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
                              controller: paiementController,
                          onChanged: (value) {
                                          },
                                          decoration: InputDecoration(
                                            labelText: 'Paiement',
                                            hintText: '(00.0 DA)',
                                            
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
            ),
             Center(child: MyButton(color: Color(0xFF060030), title: 'Sauvegarder', 
             onPressed: (){
              setState((){
                Navigator.pushNamed(context, DfcPage.pageRoute);
              CollectionReference collRef = FirebaseFirestore.instance.collection('Entreprise');
              collRef.add({
                 'nom': nomController.text,
                 'id': int.parse(idController.text),
                 'paiement': paiementController.text,
                 'ispaye': false,
          
              });
               });
             }, 
             colortext: Colors.white)),
          ],
        ),
      ),
    );
  }
}