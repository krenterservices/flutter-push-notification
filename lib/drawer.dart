import 'package:flutter/material.dart';

Drawer appDrawer(BuildContext context) {
  return Drawer(
    child: ListView(
      padding: EdgeInsets.zero, // Remove default padding
      children: <Widget>[
        const DrawerHeader(
          decoration: BoxDecoration(
            color: Colors.blue,
          ),
          child: Text(
            'Drawer Header',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
            ),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.home),
          title: const Text('Home'),
          onTap: () {
            Navigator.pop(context); // Close the drawer
            // Navigate to Home page
          },
        ),
        ListTile(
          leading: const Icon(Icons.settings),
          title: const Text('Settings'),
          onTap: () {
            Navigator.pop(context); // Close the drawer
            // Navigate to Settings page
          },
        ),
      ],
    ),
  );
}
