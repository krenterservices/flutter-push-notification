import 'package:flutter/material.dart';

AppBar appBar(BuildContext context, String title) {
  return AppBar(
    // TRY THIS: Try changing the color here to a specific color (to
    // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
    // change color while the other colors stay the same.
    backgroundColor: Theme.of(context).colorScheme.inversePrimary,
    // Here we take the value from the MyHomePage object that was created by
    // the App.build method, and use it to set our appbar title.
    // title: Text(AppLocalizations.of(context)!.title(_childCounter)),
    title: Text(title),
    actions: <Widget>[
      IconButton(
        icon: const Icon(Icons.search),
        onPressed: () {
          // Handle search button press
          print('Search button pressed!');
        },
      ),
      IconButton(
        icon: const Icon(Icons.settings),
        onPressed: () {
          // Handle settings button press
          print('Settings button pressed!');
        },
      ),
    ],
  );
}