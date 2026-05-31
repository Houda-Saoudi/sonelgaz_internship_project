import 'package:authentification_app/screens/updatecontratt.dart';
import 'package:authentification_app/screens/updatedamm.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Updatecontrat extends StatefulWidget {
  const Updatecontrat({required this.Id});
  final String Id;

  @override
  State<Updatecontrat> createState() => _UpdatecontratState();
}

class _UpdatecontratState extends State<Updatecontrat> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: Scaffold(
      backgroundColor: const Color.fromARGB(231, 237, 237, 237),

        body: StreamBuilder(
          stream: FirebaseFirestore.instance.collection('Contrat').doc(widget.Id).snapshots(),
           builder: (context, snapshot){
            if(!snapshot.hasData){
              return const CircularProgressIndicator();
            }
        
            var output = snapshot.data!.data();
            var entrepriseV = output!['entreprise'];
            var descriptionV = output!['description'];
      
            
            return Padding(
              padding: const EdgeInsets.all(25.0),
              child: Updatecontratt(entreprise: entrepriseV, description: descriptionV, contrat: widget.Id,),
              );
           },
           ),
      ),
    );
  }
}