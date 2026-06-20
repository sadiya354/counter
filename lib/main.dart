import 'package:counter/count.dart';
import 'package:counter/countercontroller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => countercontroller(),
      child: MaterialApp(debugShowCheckedModeBanner: false, home: Count()),
    ),
  );
}
 