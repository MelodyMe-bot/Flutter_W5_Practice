import 'package:flutter/material.dart';

class SelectButton extends StatefulWidget {
  const SelectButton({super.key});

  @override
  State<SelectButton> createState() => _selectButton();
}

class _selectButton extends State<SelectButton> {
  bool isSelected = false;

  String get textLabel {
    if (isSelected) {
      return 'selected';
    } else {
      return 'Not select';
    }
  }

  Color get textColor {
    if (isSelected) {
      return Colors.white;
    } else {
      return Colors.black;
    }
  }

  Color get colorBackground {
    if (isSelected) {
      return Colors.blue[500]!;
    } else {
      return Colors.blue[50]!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 400,
      height: 100,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorBackground,
        ),
        onPressed: () {
          setState(() {
            isSelected = !isSelected;
          });
        },
        child: Text(
          textLabel,
          style: TextStyle(color: textColor),
          
        ),
      ),
    );
  }
}

void main() {
  runApp(
    const MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SelectButton(),
              SizedBox(height: 20),
              SelectButton(),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    ),
  );
}
