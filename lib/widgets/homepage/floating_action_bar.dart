import 'package:flutter/material.dart';

FloatingActionButton floatingActionButton(Widget widget) {
  return FloatingActionButton(
    onPressed: () {
      /*_incrementChildCounter(); // Update child's state
      widget.onChangeLocale('es'); // Call parent's callback
      widget.onParentCounterIncrement(); // Call parent's callback*/
    },
    tooltip: 'Increment',
    child: const Icon(Icons.add),
  );
}