import 'package:flutter/material.dart';
import 'package:flutter_menuabajo/pages/finanzas.dart';
import 'package:flutter_menuabajo/pages/home.dart';
import 'package:flutter_menuabajo/pages/jales.dart';
import 'package:flutter_menuabajo/pages/school.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _paginaactual = 1;
  List<Widget> paginas = [
    const home(),
    const school(),
    const jales(),
    const finanzas(),
  ];


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Menu Inferior'),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: const Icon(Icons.add),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        body: paginas[_paginaactual],
        bottomNavigationBar: BottomNavigationBar(
          onTap: (index) {
            setState(() {
              _paginaactual = index;
            });
          },
          currentIndex: _paginaactual,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
              backgroundColor: Colors.blue,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.school),
              label: 'school',
              backgroundColor: Colors.green,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.business),
              label: 'jales',
              backgroundColor: Colors.orange,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calculate),
              label: 'finanzas',
              backgroundColor: Colors.purple,
            ),
          ]
          ),
      ),
    );
  }
}