import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/notifiers.dart';
import 'package:flutter_application_1/views/pages/home_page.dart';
import 'package:flutter_application_1/views/pages/setting_page.dart';
import 'package:flutter_application_1/views/widgets/navbar_widget.dart';
import 'package:flutter_application_1/views/pages/profile_page.dart';

List<Widget> pages = [HomePage(), ProfilePage()];

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gan Flutter Mapp'),
        actions: [
          IconButton(
            onPressed: () {
              isDarkmodeNotifier.value =
                  !isDarkmodeNotifier.value; // Toggle dark mode
            },
            icon: ValueListenableBuilder(
              valueListenable: isDarkmodeNotifier,
              builder: (context, isDarkMode, child) {
                return Icon(
                  isDarkMode
                      ? Icons.dark_mode
                      : Icons
                            .light_mode, // Change icon based on dark mode state
                );
              },
            ),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return SettingPage();
                  },
                ),
              ); // Navigate to HomePage
            },
            icon: Icon(Icons.settings),
          ),
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: selectedPageNotifier,
        builder: (context, selectedPage, child) {
          return pages.elementAt(selectedPage);
        },
      ), // Display the first page by default
      bottomNavigationBar: NavbarWidget(),
    );
  }
}
