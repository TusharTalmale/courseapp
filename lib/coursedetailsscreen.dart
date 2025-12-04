import 'package:flutter/material.dart';
import 'package:newproject/course.dart';

class Coursedetailsscreen extends StatelessWidget {

   Course course1 ; 
   Coursedetailsscreen({super.key , required this.course1 });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("couse details screen"),
      ),
      
      body: Column(
        children: [
          Center(child: Text(course1.title)),
          SizedBox(height: 10,) ,
          Text(course1.desc)
        ],
      ));
  }
}
