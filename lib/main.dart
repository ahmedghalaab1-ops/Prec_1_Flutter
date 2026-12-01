// main.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:prac_1/screens/registration_screen.dart';

class MyHttpOverrides extends HttpOverrides{
  HttpClient createHttpClient(SecurityContext? context){
    return super.createHttpClient(context) 
     ..badCertificateCallback = (X509Certificate cert,String host,int port) => true;
  }
}

void main(){
  HttpOverrides.global = MyHttpOverrides();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'products',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue
        ),
        useMaterial3: true,
      ),
      home: const RegistrationScreen(),
    );
  }
}

