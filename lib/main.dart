import 'package:currancy_converter/currancy_converter.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  //Ststeless widget are immutable and stateful are muttable
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
      return MaterialApp(
        home: CurrancyConverterPages()
      );
  }
}