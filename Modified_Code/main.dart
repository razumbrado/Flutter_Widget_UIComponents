// Importing Flutter material package
import 'package:flutter/material.dart';

// Entry point of the app
void main() => runApp(MoodSelectorApp());

// Main app widget
class MoodSelectorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mood Selector',
      home: MoodSelectorHome(),
      debugShowCheckedModeBanner: false, // Optional: hides debug banner
    );
  }
}

// Home screen widget
class MoodSelectorHome extends StatelessWidget {
  // Emoji mapping for moods
  final Map<String, String> moodEmojis = {
    'Happy': '😊',
    'Sad': '😢',
    'Excited': '🤩',
    'Tired': '😴',
    'Focused': '🎯',
  };

  // Feedback messages for each mood
  final Map<String, String> moodMessages = {
    'Happy': 'Keep smiling!',
    'Sad': 'It’s okay to feel down sometimes.',
    'Excited': 'Let that energy shine!',
    'Tired': 'Take a break—you deserve it.',
    'Focused': 'Stay sharp and keep going!',
  };

  // Mood selection dialog
  void _showMoodDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return SimpleDialog(
          title: const Text('How are you feeling today?'),
          children: moodEmojis.keys.map((mood) {
            return SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context);
                _showMoodFeedback(context, mood);
              },
              child: Text(mood),
            );
          }).toList(),
        );
      },
    );
  }

  // Feedback dialog based on selected mood
  void _showMoodFeedback(BuildContext context, String mood) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('$mood ${moodEmojis[mood]}'),
          content: Text(moodMessages[mood]!),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  // Main UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFB3E5FC), // Baby blue background
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60), // AppBar height
        child: Container(
          decoration: const BoxDecoration(
            color: Color(0xFFB3E5FC), // Baby blue
            boxShadow: [
              BoxShadow(
                color: Colors.black26, // Shadow color
                offset: Offset(0, 3),   // Horizontal, Vertical offset
                blurRadius: 6,          // How soft the shadow is
                spreadRadius: 0,        // How much it spreads
              ),
            ],
          ),
          child: AppBar(
            backgroundColor: Colors.transparent, // Transparent so Container shows
            elevation: 0, // Disable default AppBar shadow
            centerTitle: true,
            title: const Text(
              'Mood Selector',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
        ),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _showMoodDialog(context),
          child: const Text('Select Your Mood'),
        ),
      ),
    );
  }
}