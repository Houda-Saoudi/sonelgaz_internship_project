import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  MyButton({required this.color, required this.title, required this.onPressed, required this.colortext,});
  
  final Color color;
  final String title;
  final Color colortext;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(25.0),
      child: Material(
        elevation: 5,
        color: color,
        borderRadius: BorderRadius.circular(10),
        child: MaterialButton(onPressed: onPressed,
        minWidth: 510.0,
       height: 60.0,
        child: Text(title,
        style: TextStyle(
          color: colortext,
          fontSize: 20.0
        ),),
        ),
      
      ),
    );
  }
}