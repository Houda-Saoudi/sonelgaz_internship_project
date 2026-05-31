import 'package:authentification_app/screens/updatedfcc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Updatedfc extends StatefulWidget {
  const Updatedfc({required this.Id});
  final String Id;

  @override
  State<Updatedfc> createState() => _UpdatedfcState();
}

class _UpdatedfcState extends State<Updatedfc> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: Scaffold(
      backgroundColor: const Color.fromARGB(231, 237, 237, 237),

        body: StreamBuilder(
          stream: FirebaseFirestore.instance.collection('Entreprise').doc(widget.Id).snapshots(),
           builder: (context, snapshot){
            if(!snapshot.hasData){
              return const CircularProgressIndicator();
            }
        
            var output = snapshot.data!.data();
            var nomV = output!['nom'];
            var paiementV = output!['paiement'];
            
            return Padding(
              padding: const EdgeInsets.all(25.0),
              child: Updatedfcc( nom: nomV, paiement: paiementV, paye: widget.Id,),
              );
           },
           ),
      ),
    );
  }
}