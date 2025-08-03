// Base exception class for all coffee machine errors
abstract class CoffeeMachineException implements Exception {
  final String message;
  final String code;
  final DateTime timestamp;

  CoffeeMachineException(this.message, this.code) : timestamp = DateTime.now();
}

// When there's not enough water
class InsufficientWaterException extends CoffeeMachineException {
  final int requiredWater;
  final int availableWater;

  InsufficientWaterException(this.requiredWater, this.availableWater)
    : super(
        'Not enough water: Need ${requiredWater}ml, only ${availableWater}ml available',
        'INSUFFICIENT_WATER',
      );
}

// When coffee beans are empty
class NoCoffeeBeansException extends CoffeeMachineException {
  NoCoffeeBeansException()
    : super('Coffee beans container is empty', 'NO_COFFEE_BEANS');
}

// When machine needs cleaning
class MaintenanceRequiredException extends CoffeeMachineException {
  final int coffeeMadeCount;

  MaintenanceRequiredException(this.coffeeMadeCount)
    : super(
        'Machine needs cleaning after $coffeeMadeCount coffees',
        'MAINTENANCE_REQUIRED',
      );
}

class CoffeeMachine {
  int _waterLevel;
  int _coffeeBeansLevel;
  int _coffeeMadeCount;
  final int maxWaterCapacity = 1000;
  final int maxBeansCapacity = 500;

  CoffeeMachine()
    : _waterLevel = 1000,
      _coffeeBeansLevel = 500,
      _coffeeMadeCount = 0;

  void makeCoffee(String coffeeType) {
    int waterNeeded = _getWaterNeeded(coffeeType);
    int beansNeeded = _getBeansNeeded(coffeeType);

    // Check if maintenance is needed
    if (_coffeeMadeCount >= 10) {
      throw MaintenanceRequiredException(_coffeeMadeCount);
    }

    // Check water level
    if (_waterLevel < waterNeeded) {
      throw InsufficientWaterException(waterNeeded, _waterLevel);
    }

    // Check coffee beans
    if (_coffeeBeansLevel < beansNeeded) {
      throw NoCoffeeBeansException();
    }

    // Make coffee
    _waterLevel -= waterNeeded;
    _coffeeBeansLevel -= beansNeeded;
    _coffeeMadeCount++;

    print('☕ $coffeeType is ready! Enjoy!');
  }

  int _getWaterNeeded(String type) => type == 'espresso' ? 50 : 200;
  int _getBeansNeeded(String type) => type == 'espresso' ? 10 : 20;
}

class CustomExceptions implements Exception {
  String errorMessage;
  CustomExceptions(this.errorMessage);
  @override
  String toString() {
    return errorMessage;
  }
}

class DrinkTypeException extends CustomExceptions {
  DrinkTypeException() : super("please, choose a coffee valid type");
}

class OrderAdrink {
  String type;
  OrderAdrink(this.type);
  checkTheType() {
    if (type != "coffee") {
      throw DrinkTypeException();
    }
  }

  makeAdrink() {
    print("your $type is ready, enjoy!");
  }
}
