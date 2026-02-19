import 'package:flutter/material.dart';
import 'dart:async';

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
  String petName = "Your Pet";
  int happinessLevel = 50;
  int hungerLevel = 50;
  int energy = 50;
  Timer? hungerTimer;
  int happyTime = 0;
  bool gameOver = false;
  TextEditingController nameInput = TextEditingController();

  @override
  void initState() {
    super.initState();
    hungerTimer = Timer.periodic(Duration(seconds: 30), (timer) {
      setState(() {
        hungerLevel = hungerLevel + 10;
        if (hungerLevel > 100) {
          hungerLevel = 100;
        }
        if (hungerLevel == 100 && happinessLevel <= 10) {
          gameOver = true;
        }
      });
    });

    Timer.periodic(Duration(seconds: 1), (timer) {
      if (happinessLevel > 80) {
        happyTime = happyTime + 1;
      } else {
        happyTime = 0;
      }
    });
  }

  void _playWithPet() {
    setState(() {
      happinessLevel += 10;
      if (happinessLevel > 100) {
        happinessLevel = 100;
      }
      energy = energy - 10;
      if (energy < 0) {
        energy = 0;
      }
      _updateHunger();
    });
  }

  void _feedPet() {
    setState(() {
      hungerLevel -= 10;
      if (hungerLevel < 0) {
        hungerLevel = 0;
      }
      energy = energy + 5;
      if (energy > 100) {
        energy = 100;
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
    if (happinessLevel > 100) {
      happinessLevel = 100;
    }
    if (happinessLevel < 0) {
      happinessLevel = 0;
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

  @override
  Widget build(BuildContext context) {
    Color petColor = Colors.yellow;
    String moodText = "Neutral 😐";

    if (happinessLevel > 70) {
      petColor = Colors.green;
      moodText = "Happy 😊";
    }
    if (happinessLevel < 30) {
      petColor = Colors.red;
      moodText = "Unhappy 😢";
    }

    if (gameOver) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Digital Pet'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Game Over!',
                style: TextStyle(fontSize: 40, color: Colors.red),
              ),
              SizedBox(height: 20),
              Text(
                'Your pet is too hungry and sad 😢',
                style: TextStyle(fontSize: 20),
              ),
            ],
          ),
        ),
      );
    }

    if (happyTime >= 180) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Digital Pet'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'You Win! 🎉',
                style: TextStyle(fontSize: 40, color: Colors.green),
              ),
              SizedBox(height: 20),
              Text(
                'Your pet has been happy for 3 minutes!',
                style: TextStyle(fontSize: 20),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Digital Pet'),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 200,
                      child: TextField(
                        controller: nameInput,
                        decoration: InputDecoration(
                          labelText: 'Pet Name',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          if (nameInput.text.length > 0) {
                            petName = nameInput.text;
                          }
                        });
                      },
                      child: Text('Set Name'),
                    ),
                  ],
                ),
              ),
              Text('Name: $petName', style: TextStyle(fontSize: 20.0)),
              SizedBox(height: 16.0),
              Text(moodText, style: TextStyle(fontSize: 24.0)),
              SizedBox(height: 16.0),
              ColorFiltered(
                colorFilter: ColorFilter.mode(
                  petColor,
                  BlendMode.modulate,
                ),
                child: Image.asset(
                  'assets/cat.png',
                  width: 200,
                  height: 200,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 200,
                      height: 200,
                      color: petColor,
                      child: Icon(Icons.pets, size: 100),
                    );
                  },
                ),
              ),
              SizedBox(height: 16.0),
              Text('Happiness Level: $happinessLevel',
                  style: TextStyle(fontSize: 20.0)),
              SizedBox(height: 16.0),
              Text('Hunger Level: $hungerLevel',
                  style: TextStyle(fontSize: 20.0)),
              SizedBox(height: 16.0),
              Text('Energy Level: $energy', style: TextStyle(fontSize: 20.0)),
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40),
                child: LinearProgressIndicator(
                  value: energy / 100,
                  backgroundColor: Colors.grey[300],
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                  minHeight: 20,
                ),
              ),
              SizedBox(height: 32.0),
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
      ),
    );
  }
}