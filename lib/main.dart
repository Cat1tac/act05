import 'dart:async';

import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: DigitalPetApp(),
  ));
}

class DigitalPetApp extends StatefulWidget {
  @override
  _DigitalPetAppState createState() => _DigitalPetAppState();
}

class _DigitalPetAppState extends State<DigitalPetApp> {
  String petName = "Bogus";
  int happinessLevel = 50;
  int hungerLevel = 50;
  Color imageColor = Color.fromRGBO(234, 255, 2, 0);
  String petMood = '';
  final textController = TextEditingController();
  int seconds = 0;
  String winlosstext = '';
  double energylevel = 0.7;
  @override
  void initState(){
    super.initState();
    startTimer();
  }
  void _playWithPet() {
    setState(() {
      happinessLevel += 10;
      if (energylevel > 0){
        energylevel -= 0.1;
      }
      _updateHunger();
    });
  }

  void _feedPet() {
    setState(() {
      hungerLevel -= 10;
      if (energylevel < 1){
        energylevel += 0.1;
      }
      _updateHappiness();
    });
  }

  void _updateHappiness() {
    if (hungerLevel < 30) {
      happinessLevel -= 20;
    } else {
      happinessLevel += 10;
    }
  }

  void _updateHunger() {
    setState(() {
      hungerLevel += 5;
      if (hungerLevel > 100) {
        hungerLevel = 100;
        happinessLevel -= 20;
      }
    });
  }
  Color _moodColor(int happinessLevel) {
  if (happinessLevel > 70) {
    return Colors.green;
  } else if (happinessLevel >= 30) {
    return Colors.yellow;
  } else {
    return Colors.red;
  }
}

  void updateMood(){
    if (happinessLevel > 70){
      setState((){
        petMood = "Jubilant!😄";
      });
    }
    if (happinessLevel <= 70 && happinessLevel >= 30){
      setState((){
        petMood = "Melancholic...😔";
      });
    }
    if (happinessLevel < 30){
      setState((){
        petMood = "Engraged!😡";
      });
    }
  }
  void setText(){
    setState((){
      petName = textController.text;
    });
  }
  void startTimer() {
    Timer.periodic(
      Duration(seconds: 1), 
      (Timer timer){
          seconds++;
          winloss();
          updateMood();
          print(seconds);
          if (seconds % 5 == 0){
            setState((){
            hungerLevel += 10;
          });
        }
      });
  }
  void winloss(){
    if (seconds == 180 && happinessLevel > 80){
      setState(() {
        winlosstext = "You Win!";
      });
    }
    if (hungerLevel >= 100 && happinessLevel <= 10){
      setState(() {
        winlosstext = "Game Over!";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Digital Pet'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(winlosstext, style: TextStyle(fontSize: 20.0)),
            ColorFiltered(
            colorFilter: ColorFilter.mode(
              _moodColor(happinessLevel),
              BlendMode.modulate,
            ),
              child: Image.asset('assets/images/bingus.jpg'),
            ),
            Text('Mood: $petMood', style: TextStyle(fontSize: 20.0)),
            Text('Name: $petName', style: TextStyle(fontSize: 20.0)),
            SizedBox(
              width: 500,
              child: TextField(
                controller: textController,
                decoration: InputDecoration(
                  border:OutlineInputBorder(),
                  hintText: 'Pet Name'
                ),
              ),
            ),
            ElevatedButton(
              onPressed: setText, 
              child: Text('Change pet Name')
            ),
            SizedBox(height: 16.0),
            Text('Happiness Level: $happinessLevel', style: TextStyle(fontSize: 20.0)),
            SizedBox(height: 16.0),
            Text('Hunger Level: $hungerLevel', style: TextStyle(fontSize: 20.0)),
            SizedBox(height: 16.0),
            SizedBox(
              width: 800,
              child:  LinearProgressIndicator(
                value: energylevel,
                minHeight: 10.0,
              ),
            ),
            SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: _playWithPet,
              child: Text('Play with Your Pet'),
            ),
            SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: _feedPet,
              child: Text('Feed Your Pet'),
            ),
          ],
        ),
      ),
    );
  }
}
