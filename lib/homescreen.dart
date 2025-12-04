import 'package:flutter/material.dart';
import 'package:newproject/course.dart';
import 'package:newproject/coursedetailsscreen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Screen ")),
      body: Center(
        child: ListView.builder(
          itemCount: 5,
          itemBuilder: (context, index) {
            final course = mockCourses[index];

            return Column(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Coursedetailsscreen(course1: course,)),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(color: Colors.amber),
                    child: ListTile(
                      title: Text(" ${index + 1} ${course.title}"),
                      subtitle: Text(course.desc),
                    ),
                  ),
                ),

                SizedBox(height: 10),
              ],
            );
          },
        ),
      ),
    );
  }
}
