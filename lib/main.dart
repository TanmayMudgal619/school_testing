import 'dart:io';

import 'package:bitsdojo_window/bitsdojo_window.dart';
import 'package:fluent_ui/fluent_ui.dart';

void main() {
  if (!Platform.isWindows){
    throw UnsupportedError('This application only supports Windows OS.');
  }
  runApp(const App());

  doWhenWindowReady(() {
    final win = appWindow;
    win.maximize();
    win.show();
  });
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return FluentApp(
      debugShowCheckedModeBanner: false,
      title: 'Fluent UI App',
      home: NavigationView(
        appBar: NavigationAppBar(
          automaticallyImplyLeading: false,
          title: const Text('Fluent UI Navigation View'),
          backgroundColor: Colors.blue,
        ),
        content: Center(
          child: Text(
            'Hello, Fluent UI!',
          ),
        ),
      ),
    );
  }
}