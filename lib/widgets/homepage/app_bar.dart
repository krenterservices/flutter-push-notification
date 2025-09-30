import 'package:flutter/material.dart';

enum MenuItem { itemOne, itemTwo, itemThree }

AppBar appBar(BuildContext context, String title, final dynamic onChangeLocale) {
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
        icon: const Icon(Icons.language),
        onPressed: () {
          // Handle settings button press
          print('Settings button pressed!');
        },
      ),
      PopupMenuButton<MenuItem>(
        onSelected: (MenuItem result) {
          // Handle the selection of a menu item
          switch (result) {
            case MenuItem.itemOne:
              onChangeLocale('es');
              print('Item One selected');
              break;
            case MenuItem.itemTwo:
              onChangeLocale('pt');
              print('Item Two selected');
              break;
            case MenuItem.itemThree:
              onChangeLocale('or');
              print('Item Three selected');
              break;
          }
        },
        itemBuilder: (BuildContext context) => <PopupMenuEntry<MenuItem>>[
          const PopupMenuItem<MenuItem>(
            value: MenuItem.itemOne,
            child: Text('Spinish'),
          ),
          const PopupMenuItem<MenuItem>(
            value: MenuItem.itemTwo,
            child: Text('Partugese'),
          ),
          const PopupMenuItem<MenuItem>(
            value: MenuItem.itemThree,
            child: Text('Oriya'),
          ),
        ],
      ),
    ],
  );
}