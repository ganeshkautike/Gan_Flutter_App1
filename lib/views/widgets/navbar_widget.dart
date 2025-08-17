import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/notifiers.dart';

// A simple stateful Navbar widget with 3 items
class NavbarWidget extends StatelessWidget {
  const NavbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: selectedPageNotifier,
      builder: (context, selectedPage, child) {
        return NavigationBar(
          destinations: [
            NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.person), label: 'Person'),
          ],
          onDestinationSelected: (int value) {
            selectedPageNotifier.value = value; // Update the selected page
            // Trigger a rebuild to reflect the change
          },
          selectedIndex: selectedPage,
        );
      },
    );
  }
}
