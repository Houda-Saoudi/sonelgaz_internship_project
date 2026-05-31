import 'package:authentification_app/screens/updateFF.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class UpdateT extends StatefulWidget {
  const UpdateT({required this.Id});
  final String Id;

  @override
  State<UpdateT> createState() => _UpdateTState();
}

class _UpdateTState extends State<UpdateT> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: Scaffold(
      backgroundColor: const Color.fromARGB(231, 237, 237, 237),

        body: StreamBuilder(
          stream: FirebaseFirestore.instance.collection('FicheTechnique').doc(widget.Id).snapshots(),
           builder: (context, snapshot){
            if(!snapshot.hasData){
              return const CircularProgressIndicator();
            }
        
            var output = snapshot.data!.data();
            var descriptionV = output!['description'];
            var statusV = output!['status'];
            
            return Padding(
              padding: const EdgeInsets.all(25.0),
              child: UpdateFF(description: descriptionV, status: statusV, fiche: widget.Id,),
              );
           },
           ),
      ),
    );
  }
}