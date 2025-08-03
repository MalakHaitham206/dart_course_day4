// class Vehicle {
//   String brand;
//   String model;
//   int year;
//   late String _owner;

//   Vehicle(this.brand, this.model, this.year);
//   set setOwner(String name) {
//     _owner = name;
//   }

//   String get owner => _owner;
//   void startEngine() {
//     print('$brand $model engine started');
//   }

//   void displayInfo() {
//     print('Vehicle: $year $brand $model');
//   }
// }

// class Car extends Vehicle {
//   int doors;
//   String fuelType;
//   late String _nextOwner;

//   Car(super.brand, super.model, super.year, this.doors, this.fuelType);

//   @override
//   void startEngine() {
//     super.startEngine(); // Call parent method first
//     print('Car is ready to drive');
//   }

//   @override
//   void displayInfo() {
//     super.displayInfo(); // Call parent method
//     print('Doors: $doors, Fuel: $fuelType');
//   }

//   @override
//   set setOwner(String name) {
//     _nextOwner = name;
//   }

//   String get nextOwner => _nextOwner;
// }

class Vehicle {
  String brand;
  String model;
  String? color;
  int year;
  Vehicle({
    required this.brand,
    required this.model,
    required this.year,
    this.color,
  });
  void startEngine() {
    print("start the engine");
  }

  void displayInfo() {
    print('''Brand: $brand
Model: $model
Color: ${color ?? "The color not specified"}
Year:$year ''');
  }
}

class Car extends Vehicle {
  double tanckLevel;
  final double _maxTanckLevel = 90;
  double amount;
  Car({
    required this.tanckLevel,
    required this.amount,
    required super.brand,
    required super.model,
    required super.year,
    super.color,
  });
  void chargeTheTanck() {
    if (tanckLevel >= _maxTanckLevel) {
      print("Full");
    } else if ((tanckLevel + amount) >= _maxTanckLevel) {
      print("charged");
    } else {
      print("add more amount");
    }
  }

  @override
  void displayInfo() {
    super.displayInfo();
    print('''Tanck Level: $tanckLevel''');
  }
}
