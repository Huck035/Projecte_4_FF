import 'package:flutter/material.dart';
import 'dart:async';
import 'package:digimon/finalfantasy_model.dart';
import 'package:digimon/finalfantasy_list.dart';
import 'package:digimon/new_finalfantasy_form.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FINAL FANTASY',
      theme: ThemeData(brightness: Brightness.dark),
      home: const MyHomePage(
        title: 'FINAL FANTASY',
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;
  const MyHomePage({super.key, required this.title});

  @override
  // ignore: library_private_types_in_public_api
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<FinalFantasy> initialFinalFantasy = [
    FinalFantasy('Final Fantasy VII'),
    FinalFantasy('Final Fantasy X'),
    FinalFantasy('Final Fantasy XV'),
    FinalFantasy('Final Fantasy VI'),
  ];

  Future _showNewFinalFantasyForm() async {
    FinalFantasy? newFinalFantasy = await Navigator.of(context).push(
      MaterialPageRoute(builder: (BuildContext context) {
        return AddFinalFantasyFormPage(initialFinalFantasy);
      }),
    );
    //print(newFinalFantasy);
    if (newFinalFantasy != null) {
      initialFinalFantasy.add(newFinalFantasy);
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    var key = GlobalKey<ScaffoldState>();
    return Scaffold(
      key: key,
      appBar: AppBar(
        title: Text(widget.title,
            style: const TextStyle(color: Color.fromARGB(255, 8, 90, 222))),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 180, 225, 245),
        actions: <Widget>[
          IconButton(
            icon: const Icon(
              Icons.add,
              color: Color.fromARGB(255, 8, 90, 222),
            ),
            onPressed: _showNewFinalFantasyForm,
          ),
        ],
      ),
      body: Container(
          color: const Color.fromARGB(255, 88, 111, 137),
          child: Center(
            child: FinalFantasyList(initialFinalFantasy),
          )),
    );
  }
}
