import 'package:authentification_app/screens/updatedamm.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Updatedam extends StatefulWidget {
  const Updatedam({required this.descriptionaff});
  final String descriptionaff;

  @override
  State<Updatedam> createState() => _UpdatedamState();
}

class _UpdatedamState extends State<Updatedam> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: Scaffold(
      backgroundColor: const Color.fromARGB(231, 237, 237, 237),

        body: StreamBuilder(
          stream: FirebaseFirestore.instance.collection('AvisAppelOffre').doc(widget.descriptionaff).snapshots(),
           builder: (context, snapshot){
            if(!snapshot.hasData){
              return const CircularProgressIndicator();
            }
        
            var output = snapshot.data!.data();
            var critereV = output!['critere'];
            var descriptionV = output!['description'];
            
            return Padding(
              padding: const EdgeInsets.all(25.0),
              child: Updatedamm(critere: critereV, description: descriptionV, appel: widget.descriptionaff,),
              );
           },
           ),
      ),
    );
  }
}