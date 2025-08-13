import 'package:flutter/cupertino.dart';

class SplashData {
  final String name;
  final int age;
  final String address;
  final bool isFinished;
  final TextEditingController? splashName;

  SplashData({
    required this.name,
    required this.age,
    required this.address,
    required this.isFinished,
    this.splashName,
  });

  // Named constructor for default initial values
  factory SplashData.initial() {
    return SplashData(
        name: "Sajib Saha",
        age: 30,
        address: "Dhaka, Bangladesh",
        isFinished: false,
        splashName: TextEditingController());
  }

  SplashData copyWith({
    String? name,
    int? age,
    String? address,
    bool? isFinished,
    TextEditingController? splashName,
  }) {
    return SplashData(
      name: name ?? this.name,
      age: age ?? this.age,
      address: address ?? this.address,
      isFinished: isFinished ?? this.isFinished,
      splashName: splashName ?? this.splashName,
    );
  }
}
