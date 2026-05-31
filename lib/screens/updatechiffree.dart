import 'package:authentification_app/screens/auth_cotroller.dart';
import 'package:authentification_app/screens/district_page.dart';
import 'package:authentification_app/widgets/my_button.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Updatechiffree extends StatefulWidget {
  const Updatechiffree({
    required this.cout,
    required this.chiffre,
  });

  final int cout;
  final String chiffre;

  @override
  State<Updatechiffree> createState() => _UpdatechiffreeState();
}

class _UpdatechiffreeState extends State<Updatechiffree> {
  // Declare TextEditingControllers here
  final _formKey = GlobalKey<FormState>();
  final _formKey1 = GlobalKey<FormState>();
  final TextEditingController coutController = TextEditingController();
  final TextEditingController idController = TextEditingController();


  void _showEstimationDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) => SizedBox(
        height: 100.0,
        child: AlertDialog(
          title: Text('Estimation de l\'affaire'),
          content: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
             
              Form(
                key: _formKey1,
                child: TextFormField(
                  controller: coutController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Coût',
                    hintText: 'DA',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Veuillez entrer un montant';
                    }
                    if (double.tryParse(value) == null) {
                      return 'Veuillez entrer un nombre valide';
                    }
                    return null;
                  },
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // ferme le dialog
              },
              child: Text(
                'Annuler',
                style: TextStyle(
                  color: Color(0xFF060030),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                if (_formKey.currentState!.validate()) {
                  final estimation = coutController.text.trim();
                  Navigator.of(context).pop();
                }
                setState(() {
                  Navigator.pushNamed(context, DistrictPage.pageRoute);
                  CollectionReference collRef =
                      FirebaseFirestore.instance.collection('Chiffrage');
                  collRef.add({
            
                    'cout': int.parse(coutController.text),
                  });
                });
              },
              child: Text(
                'Valider',
                style: TextStyle(
                  color: Color(0xFF060030),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void initState() {
    coutController.text = widget.cout.toString();
    super.initState();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(231, 237, 237, 237),
  body: EstimationFormWidget(context),
    );
  }
  Widget EstimationFormWidget(BuildContext context) {
    return Center(
      child: Card(
        margin: EdgeInsets.all(16),
        elevation: 6,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Estimation de l\'affaire',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  )),
              SizedBox(height: 16),
              
        
              Form(
                key: _formKey1,
                child: TextFormField(
                  controller: coutController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Coût',
                    hintText: 'DA',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Veuillez entrer un montant';
                    }
                    if (double.tryParse(value) == null) {
                      return 'Veuillez entrer un nombre valide';
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text('Annuler',
                        style: TextStyle(color: Color(0xFF060030))),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      if (
                          _formKey1.currentState!.validate()) {
                        await FirebaseFirestore.instance
    .collection('Chiffrage')
    .doc(widget.chiffre)
    .update({
  'cout': int.parse(coutController.text),
                        });

                        Navigator.pushNamed(
                            context, DistrictPage.pageRoute);
                      }
                    },
                    child: Text('Valider',
                        style: TextStyle(color: Color(0xFF060030))),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
