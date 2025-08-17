import 'package:flutter/material.dart';
import 'package:flutter_application_1/views/pages/home_page.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  TextEditingController nameController = TextEditingController();
  bool? isChecked1 = false;
  bool? isChecked2 = false;
  bool isSwitched1 = false;
  bool isSwitched2 = false;
  int SliderValue = 0;
  String? memuItem = 'e2';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gan Setting Page'),
        automaticallyImplyLeading: false,
        leading: BackButton(
          onPressed: () {
            Navigator.pop(context); // Navigate back to the previous page
          },
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DropdownButton(
                value: memuItem,
                items: [
                  DropdownMenuItem(value: 'e1', child: Text('Element 1')),
                  DropdownMenuItem(value: 'e2', child: Text('Element 2')),
                  DropdownMenuItem(value: 'e3', child: Text('Element 3')),
                ],
                onChanged: (value) {
                  setState(() {
                    memuItem = value as String?;
                    print('Selected item: $memuItem');
                  });
                },
              ),
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Enter Name',
                  border: OutlineInputBorder(),
                ),
                onSubmitted: (value) {
                  setState(() {});
                },
              ),
              Padding(padding: const EdgeInsets.all(5.0)),
              Text(nameController.text),
              Checkbox(
                tristate: true,
                value: isChecked1,
                onChanged: (bool? value) {
                  setState(() {
                    isChecked1 = value;
                  });
                },
              ),
              CheckboxListTile(
                //tristate: true,
                title: Text('click me'),
                value: isChecked2,
                onChanged: (bool? value) {
                  setState(() {
                    isChecked2 = value;
                  });
                },
              ),
              Switch(
                value: isSwitched1,
                onChanged: (bool value) {
                  setState(() {
                    isSwitched1 = value;
                  });
                },
              ),
              SwitchListTile.adaptive(
                title: Text('Switch me'),
                value: isSwitched2,
                onChanged: (bool value) {
                  setState(() {
                    isSwitched2 = value;
                  });
                },
              ),
              Slider.adaptive(
                value: SliderValue.toDouble(),
                min: 0,
                max: 100,
                divisions: 100,
                label: SliderValue.toString(),
                onChanged: (double value) {
                  setState(() {
                    SliderValue = value.toInt();
                  });
                  print('Gan Slider Value: $SliderValue');
                },
              ),
              GestureDetector(
                onTap: () {
                  print('Image tapped');
                },
                child: Image.asset(
                  'assets/images/background1.jpg',
                  width: double.infinity,
                  height: 20,
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(5.0),
                child: InkWell(
                  splashColor: Colors.cyan,
                  onTap: () {
                    print('InkWell tapped');
                  },
                  child: Container(
                    width: double.infinity,
                    height: 20,
                    color: Colors.white12,
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return HomePage();
                      },
                    ),
                  ); // Navigate to HomePage
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white24,
                ),
                child: Text(' Elavated Submit'),
              ),
              ElevatedButton(
                onPressed: () {
                  print('ElevatedButton normal pressed');
                },
                child: Text(' Elavated normal Submit'),
              ),
              FilledButton(
                onPressed: () {
                  print('Filled button pressed');
                },
                child: Text('Filled button pressed'),
              ),
              TextButton(
                onPressed: () {
                  print('Text button pressed');
                },
                child: Text('Text button pressed'),
              ),
              OutlinedButton(
                onPressed: () {
                  print('Text button pressed');
                },
                child: Text('Text button pressed'),
              ),
              CloseButton(
                onPressed: () {
                  print('Close button pressed');
                },
              ),
              BackButton(
                onPressed: () {
                  print('Back button pressed');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
