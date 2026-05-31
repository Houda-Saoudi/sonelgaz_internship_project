import 'package:authentification_app/screens/updatechiffree.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Updatechiffre extends StatefulWidget {
  const Updatechiffre({required this.Id});
  final String Id;

  @override
  State<Updatechiffre> createState() => _UpdatechiffreState();
}

class _UpdatechiffreState extends State<Updatechiffre> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: Scaffold(
      backgroundColor: const Color.fromARGB(231, 237, 237, 237),

        body: StreamBuilder(
          stream: FirebaseFirestore.instance.collection('Chiffrage').doc(widget.Id).snapshots(),
           builder: (context, snapshot){
            if(!snapshot.hasData){
              return const CircularProgressIndicator();
            }
        
            var output = snapshot.data!.data();
            var coutV = output!['cout'];
            
            
            return Padding(
              padding: const EdgeInsets.all(25.0),
              child: Updatechiffree(cout: coutV, chiffre: widget.Id,),
              );
           },
           ),
      ),
    );
  }
}