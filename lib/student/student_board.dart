import 'package:dev/widgets/horizontal_tile.dart';
import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/material.dart' hide ListTile, Colors;

class StudentBoard extends StatefulWidget {
  const StudentBoard({super.key});

  @override
  State<StudentBoard> createState() => _StudentBoardState();
}

class _StudentBoardState extends State<StudentBoard> {

  TextEditingController formId = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Column(
            children: [
              Expanded(
                child: Column(
                  children: [
                    Column(
                      children: [
                        Text("I.D."),
                        TextBox(
                          placeholder: "I.D.",
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              Text("Session"),
                              DropDownButton(
                                  items: [
                                    MenuFlyoutItem(text: Text("2020-2021"), onPressed: (){})
                                  ],
                                title: Text("Session"),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              TextBox(
                                placeholder: "College",
                              )
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              Text("I.D."),
                              TextBox()
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              Text("I.D."),
                              TextBox()
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
        Expanded(
          flex: 1,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: SizedBox.expand(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  children: [
                    HorizontalTile(title: 'Tanmay Mudgal', subtitle: 'Class-X',),
                    HorizontalTile(title: 'Tanmay Mudgal', subtitle: 'Class-X',),
                    HorizontalTile(title: 'Tanmay Mudgal', subtitle: 'Class-X',),
                    HorizontalTile(title: 'Tanmay Mudgal', subtitle: 'Class-X',),
                    HorizontalTile(title: 'Tanmay Mudgal', subtitle: 'Class-X',),
                    HorizontalTile(title: 'Tanmay Mudgal', subtitle: 'Class-X',),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
