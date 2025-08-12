class SplashData {
  final String name;
  final int age;
  final String address;
  final bool isFinished;

  SplashData({
    required this.name,
    required this.age,
    required this.address,
    required this.isFinished,
  });

  // Named constructor for default initial values
  factory SplashData.initial() {
    return SplashData(
      name: "Sajib Saha",
      age: 30,
      address: "Dhaka, Bangladesh",
      isFinished: false,
    );
  }

  SplashData copyWith({
    String? name,
    int? age,
    String? address,
    bool? isFinished,
  }) {
    return SplashData(
      name: name ?? this.name,
      age: age ?? this.age,
      address: address ?? this.address,
      isFinished: isFinished ?? this.isFinished,
    );
  }
}
