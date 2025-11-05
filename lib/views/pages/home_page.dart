import 'package:flutter/material.dart';
import 'package:flutter_application_2/data/constants.dart';
import 'package:flutter_application_2/views/pages/course_page.dart';
import 'package:flutter_application_2/widgets/container_widget.dart';
import 'package:flutter_application_2/widgets/hero_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> list = [
      KValue.basicLayout,
      KValue.cleanUi,
      KValue.fixBugs,
      KValue.keyConcepts,
    ];
    return Padding(
      // padding: EdgeInsets.all(20.0),
      padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 10.0),
            HeroWidget(title: 'Flutter Mapp', nextPage: CoursePage()),
            // ContainerWidget(title: 'Basic Layout', description: 'This is a description',),
            // ContainerWidget(title: 'Basic Layout', description: 'This is a description',),
            // ContainerWidget(title: 'Basic Layout', description: 'This is a description',),
            // ContainerWidget(title: 'Basic Layout', description: 'This is a description',),
            // ContainerWidget(title: 'Basic Layout', description: 'This is a description',),
            // Column(
            //   children: List.generate(3, (index) {
            //     return ContainerWidget(
            //       title: 'Basic Layout',
            //       description: 'This is a description',
            //     );
            //   }),
            // ),
            ...List.generate(4, (index) {
              return ContainerWidget(
                title: list.elementAt(index),
                description: 'This is a description',
              );
            }),
          ],
        ),
      ),
    );
  }
}
