mixin Flyable {
  double altitude = 0;
  double maxAltitude = 1000;

  void takeOff() {
    if (altitude == 0) {
      altitude = 100;
      print('Taking off... now at ${altitude}m');
    } else {
      print('Already flying at ${altitude}m');
    }
  }

  void fly(double targetAltitude) {
    if (targetAltitude > maxAltitude) {
      print('Cannot fly above ${maxAltitude}m');
      return;
    }
    altitude = targetAltitude;
    print('Flying at ${altitude}m');
  }

  void land() {
    altitude = 0;
    print('Landed safely');
  }
}
mixin Swimmable {
  double depth = 0;
  double maxDepth = 100;

  void dive(double targetDepth) {
    if (targetDepth > maxDepth) {
      print('Cannot dive below ${maxDepth}m');
      return;
    }
    depth = targetDepth;
    print('Swimming at ${depth}m depth');
  }

  void surface() {
    depth = 0;
    print('Surfaced');
  }
}

mixin Trackable {
  List<String> locations = [];

  void updateLocation(String location) {
    locations.add('${DateTime.now()}: $location');
    print('Location updated: $location');
  }

  void showHistory() {
    print('Location History:');
    for (String location in locations) {
      print('  $location');
    }
  }
}

// Base class
class Animal {
  String name;
  String species;

  Animal(this.name, this.species);

  void eat() {
    print('$name is eating');
  }
}

// Multiple mixins usage
class Duck extends Animal with Flyable, Swimmable, Trackable {
  Duck(super.name, super.species);
  void quack() {
    print('$name says: Quack!');
  }

  // Override mixin behavior
  @override
  void takeOff() {
    print('$name flaps wings');
    super.takeOff();
  }
}
