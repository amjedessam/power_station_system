import 'package:flutter/cupertino.dart';

class UnboardingContent {
  String images;
  String title;
  String description;
  UnboardingContent(
      {required this.description, required this.images, required this.title});
}

List<UnboardingContent> contents = [
  UnboardingContent(
      description: 'Pick your food from our menu\n       More than 35 times',
      images: 'images/screen1.png',
      title: 'Select from Our  Best Menu'),
  UnboardingContent(
      description:
          'You can pay cash on delivery and\n    Card payment is available',
      images: 'images/screen2.png',
      title: 'Easy and Online Payment'),
  UnboardingContent(
      description: 'Deliver your food at our\n             Doorstep',
      images: 'images/screen3.png',
      title: 'Quick Delivery at  your Doorstep')
];
