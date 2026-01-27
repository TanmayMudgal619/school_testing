import 'package:dev/helpers/app_settings.dart';
import 'package:dev/student/student_board.dart';
import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' hide Colors, IconButton;
import 'package:win_core/windows_core.dart';
import 'package:win_core/window_handler.dart';

void main() {
  WindowsCore.checkOS();
  runApp(const App());
  WindowHandler().initWindow(maximized: true);
}

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  var currentPanelIndex = 4;

  @override
  Widget build(BuildContext context) {
    return FluentApp(
      debugShowCheckedModeBanner: false,
      title: AppSettings.schoolName,
      home: NavigationView(
        pane: NavigationPane(
          onChanged: (index){
            if (index != currentPanelIndex){
              setState(() {
                currentPanelIndex = index;
              });
            }
          },
          selected: currentPanelIndex,
          items: [
            PaneItemHeader(
                header: SizedBox(
                  height: 200,
                  child: IconButton(
                    icon: Icon(FluentIcons.photo2_add),
                    onPressed: (){},
                  ),
                ),
            ),
            PaneItem(
                icon: Icon(Icons.dashboard),
                title: Text("Dashboard"),
                body: Placeholder(),
            ),
            PaneItemExpander(
                icon: Icon(CupertinoIcons.person_2_square_stack),
                title: Text("Employees"),
                items: [
                  PaneItem(
                    icon: Icon(Icons.school ),
                    title: Text("Teacher"),
                    body: Placeholder(),
                  ),
                  PaneItem(
                    icon: Icon(FluentIcons.broom),
                    title: Text("Workers"),
                    body: Placeholder(),
                  ),
                ],
                body: Placeholder(),
            ),
            PaneItem(
              icon: Icon(FluentIcons.group),
              title: Text("Students"),
              body: StudentBoard(),
            ),
          ]
        ),
      ),
    );
  }
}