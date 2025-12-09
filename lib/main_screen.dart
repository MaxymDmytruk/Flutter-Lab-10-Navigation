import 'package:flutter/material.dart';
import 'preview_screen.dart';

enum PreviewResult { ok, cancel, unknown }

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final TextEditingController _textController = TextEditingController();
  double _fontSize = 30.0;
  String _message = "Ready";

  void _showMessageDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
          icon: Image.asset('assets/images/robot.png', height: 50),
          content: Text(
            message,
            textAlign: TextAlign.center,
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void _navigateToPreview() async {
    if (_textController.text.isEmpty) {
      _showMessageDialog("Please enter some text.");
      return;
    }
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PreviewScreen(
          text: _textController.text,
          fontSize: _fontSize,
        ),
      ),
    );

    setState(() {
      if (result == PreviewResult.ok) {
        _message = 'Cool!';
      } else if (result == PreviewResult.cancel) {
        _message = "Let’s try something else.";
      } else if (result == PreviewResult.unknown) {
        _message = "Don't know what to say.";
      }
    });

    if (result != null) {
      _showMessageDialog(_message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = Theme.of(context).colorScheme.primary;
    final Color appBarColor = primaryColor;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Text previewer'),
        backgroundColor: appBarColor,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                TextField(
                  controller: _textController,
                  decoration: const InputDecoration(
                    labelText: 'Text:',
                    hintText: 'Enter some text',
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    border: OutlineInputBorder(),
                    labelStyle: TextStyle(fontSize: 18.0, color: Colors.black54),
                  ),
                ),
                const SizedBox(height: 30),

                Text('Font size: ${_fontSize.round()}', style: const TextStyle(fontSize: 16)),
                Slider(
                  value: _fontSize,
                  min: 10.0,
                  max: 60.0,
                  divisions: 50,
                  label: _fontSize.round().toString(),
                  onChanged: (double value) {
                    setState(() {
                      _fontSize = value;
                    });
                  },
                ),
                const SizedBox(height: 40),

                ElevatedButton(
                  onPressed: _navigateToPreview,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Theme.of(context).colorScheme.onPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text('Preview'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}