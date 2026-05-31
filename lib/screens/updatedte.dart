import 'package:authentification_app/screens/updatedtee.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Updatedte extends StatefulWidget {
  const Updatedte({required this.Id});
  final String Id;

  @override
  State<Updatedte> createState() => _UpdatedteState();
}

class _UpdatedteState extends State<Updatedte> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: Scaffold(
      backgroundColor: const Color.fromARGB(231, 237, 237, 237),

        body: StreamBuilder(
          stream: FirebaseFirestore.instance.collection('AffaireDTE').doc(widget.Id).snapshots(),
           builder: (context, snapshot){
            if(!snapshot.hasData){
              return const CircularProgressIndicator();
            }
        
            var output = snapshot.data!.data();
            var typeV = output!['type'];
            var titreV = output!['titre'];
            var descriptionV = output!['description'];
            var statusV = output!['status'];
            
            return Padding(
              padding: const EdgeInsets.all(25.0),
              child: Updatedtee(type: typeV, titre: titreV, description: descriptionV, status: statusV, affaire: widget.Id,),
              );
           },
           ),
      ),
    );
  }
}