import 'package:flutter/material.dart';
import 'package:digimon/finalfantasy_model.dart';
//import 'dart:async';


class FinalFantasyDetailPage extends StatefulWidget {
  final FinalFantasy finalfantasy;
  const FinalFantasyDetailPage(this.finalfantasy, {super.key});

  @override
  // ignore: library_private_types_in_public_api
  _FinalFantasyDetailPageState createState() => _FinalFantasyDetailPageState();
}

class _FinalFantasyDetailPageState extends State<FinalFantasyDetailPage> {
  final double finalFantasyAvartarSize = 150.0;
  double _sliderValue = 10.0;

  Widget get addYourRating {
    return Column(
      children: <Widget>[
        Container(
          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Flexible(
                flex: 1,
                child: Slider(
                  activeColor: const Color(0xFF0B479E),
                  min: 0.0,
                  max: 10.0,
                  value: _sliderValue,
                  onChanged: (newRating) {
                    setState(() {
                      _sliderValue = newRating;
                    });
                  },
                ),
              ),
              Container(
                  width: 50.0,
                  alignment: Alignment.center,
                  child: Text(
                    '${_sliderValue.toInt()}',
                    style: const TextStyle(color: Colors.black, fontSize: 25.0),
                  )),
            ],
          ),
        ),
        submitRatingButton,
      ],
    );
  }

  void updateRating() {
      setState(() {
        widget.finalfantasy.rating = _sliderValue.toInt();
      });
  }

  Widget get submitRatingButton {
    return ElevatedButton(
      onPressed: () => updateRating(),
      child: const Text('Submit'),
    );
  }

  Widget get finalfantasyImage {
    return Hero(
      tag: widget.finalfantasy,
      child: Container(
        height: finalFantasyAvartarSize,
        width: finalFantasyAvartarSize,
        constraints: const BoxConstraints(),
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: const [
              BoxShadow(offset: Offset(1.0, 2.0), blurRadius: 2.0, spreadRadius: -1.0, color: Color(0x33000000)),
              BoxShadow(offset: Offset(2.0, 1.0), blurRadius: 3.0, spreadRadius: 0.0, color: Color(0x24000000)),
              BoxShadow(offset: Offset(3.0, 1.0), blurRadius: 4.0, spreadRadius: 2.0, color: Color(0x1f000000))
            ],
            image: DecorationImage(fit: BoxFit.cover, image: NetworkImage(widget.finalfantasy.imageUrl ?? ""))),
      ),
    );
  }

  Widget get rating {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        const Icon(
          Icons.star,
          size: 40.0,
          color: Colors.black,
        ),
        Text('${widget.finalfantasy.rating}/10', style: const TextStyle(color: Colors.black, fontSize: 30.0))
      ],
    );
  }

  Widget get finalfantasyProfile {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32.0),
      decoration: const BoxDecoration(
        color: Color(0xFFABCAED),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          finalfantasyImage,
          Text(widget.finalfantasy.name, style: const TextStyle(color: Colors.black, fontSize: 32.0)),
          Text('${widget.finalfantasy.platformFF}', style: const TextStyle(color: Colors.black, fontSize: 20.0)),
          Text('${widget.finalfantasy.releaseYearFF}', style: const TextStyle(color: Colors.black, fontSize: 32.0)),
          Padding(
            padding: const EdgeInsets.only(top: 20.0),
            child: rating,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFABCAED),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B479E),
        title: Text('Meet ${widget.finalfantasy.name}'),
      ),
      body: ListView(
        children: <Widget>[finalfantasyProfile, addYourRating],
      ),
    );
  }
}
