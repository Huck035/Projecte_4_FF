import 'package:digimon/finalfantasy_model.dart';
import 'package:flutter/material.dart';

class AddFinalFantasyFormPage extends StatefulWidget {
  final List<FinalFantasy> existing;
  const AddFinalFantasyFormPage(this.existing, {super.key});

  @override
  // ignore: library_private_types_in_public_api
  _AddFinalFantasyFormPageState createState() => _AddFinalFantasyFormPageState();
}

class _AddFinalFantasyFormPageState extends State<AddFinalFantasyFormPage> {
  TextEditingController nameController = TextEditingController();

  Future<void> submitPup(BuildContext context) async {
    if (nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: Colors.redAccent,
        content: Text('You forgot to insert the FF game name'),
      ));
      return;
    }

    final alreadyAdded = widget.existing.any(
      (f) => f.name.toLowerCase() == nameController.text.toLowerCase(),
    );

    if (alreadyAdded) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: Colors.redAccent,
        content: Text('This game is already in your list'),
      ));
      return;
    }

    var newFinalFantasy = FinalFantasy(nameController.text);
    await newFinalFantasy.getImageUrl();

    if (!context.mounted) return;

    if (newFinalFantasy.imageUrl == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: Colors.redAccent,
        content: Text("This Game Doesn't Exist"),
      ));
    } else {
      Navigator.of(context).pop(newFinalFantasy);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add a new Final Fantasy'),
        backgroundColor: const Color(0xFF0B479E),
      ),
      body: Container(
        color: const Color.fromARGB(255, 88, 111, 137),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 32.0),
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: TextField(
                controller: nameController,
                style: const TextStyle(decoration: TextDecoration.none),
                decoration: const InputDecoration(
                  labelText: 'Final Fantasy Name',
                  labelStyle: TextStyle(color: Colors.black),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Builder(
                builder: (context) {
                  return ElevatedButton(
                    onPressed: () => submitPup(context),
                    child: const Text('Submit Game'),
                  );
                },
              ),
            )
          ]),
        ),
      ),
    );
  }
}
