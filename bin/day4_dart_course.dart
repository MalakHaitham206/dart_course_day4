import 'package:day4_dart_course/abstraction.dart';
import 'package:day4_dart_course/custom_exceptions.dart';
import 'package:day4_dart_course/inheritance.dart' show Car;
import 'package:day4_dart_course/mixin.dart';
import 'package:day4_dart_course/polymorphism.dart';

void main(List<String> arguments) {
  Car myCar = Car(
    tanckLevel: 90,
    amount: 40,
    brand: "BMW",
    model: "BMW",
    year: 2025,
    color: "red",
  );
  myCar.displayInfo();

  PartTimeEmployee malak = PartTimeEmployee("malak", 20, 200);
  FullTimeEmployee shahd = FullTimeEmployee("shahd", 20, 200);
  malak.calculateSalary();
  malak.displayInfo();
  shahd.calculateSalary();
  shahd.displayInfo();

  Coffee coffee = Coffee("coffe");
  coffee.prepareAdrink();
  Tea tea = Tea("coffe", 2);
  tea.prepareAdrink();
  print(tea.toString());

  Duck myDuck = Duck("ducky", "Duck");
  List<String> lis = [];

  print(myDuck.maxDepth);
  var str = 12.5 as num;

  print(str.runtimeType);
  CoffeeMachine machine = CoffeeMachine();
  OrderAdrink order = OrderAdrink("coffee");
  try {
    order.checkTheType();
    order.makeAdrink();
  } catch (e) {
    print(e.toString());
  } finally {
    print("your proccess is end!");
  }

  // try {
  //   // Make several coffees
  //   machine.makeCoffee('espresso');
  //   machine.makeCoffee('americano');

  //   // This might cause an exception
  //   for (int i = 0; i < 15; i++) {
  //     machine.makeCoffee('americano');
  //   }
  // } on InsufficientWaterException catch (e) {
  //   print('Water problem: $e');
  //   print('Please refill the water tank');
  // } on NoCoffeeBeansException catch (e) {
  //   print('Bean problem: $e');
  //   print('Please add more coffee beans');
  // } on MaintenanceRequiredException catch (e) {
  //   print('Maintenance needed: $e');
  //   print('Please clean the machine');
  // } catch (e) {
  //   print('Unexpected error: $e');
  // }
}
