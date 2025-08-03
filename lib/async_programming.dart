// This blocks - everything waits
import 'dart:async';
import 'dart:io';

// This blocks - everything waits
readFileSync(String path) {
  // Simulate file reading
  return File(path).readAsString();
}

void syncExample() {
  print('Starting...');
  String data = readFileSync('large_file.txt'); // Blocks here!
  print('File content: $data');
  print('Done!');
}

Future<String> readFile(String path) async {
  // Simulate file reading
  return await File(path).readAsString();
}

Future<String> asyncExample() async {
  print('Starting...');
  String data = await readFile('large_file.txt'); // Doesn't block!
  print('File content: $data');
  print('Done!');
  return data;
}

Future<dynamic> func1() async {
  return await readFile('large_file.txt');
}

Future<dynamic> func2() async {
  return await readFile('large_file.txt');
}

Future<dynamic> func3() async {
  return await readFile('large_file.txt');
}

List<Future<dynamic> Function()> yourList = [func1, func2, func3];

// Creating Futures
Future<String> fetchUserName() {
  // Simulate network delay
  return Future.delayed(Duration(seconds: 2), () => 'Malak haitham');
}

Future<int> calculateResult(int input) {
  return Future.delayed(Duration(seconds: 1), () {
    if (input < 0) {
      throw ArgumentError('Input must be positive');
    }
    return input * input;
  });
}

// Immediate Futures
Future<String> getImmediateValue() {
  return Future.value('Immediate result');
}

Future<String> getImmediateError() {
  return Future.error('Something went wrong');
}

// Function that returns Future<String>
Future<String> fetchData() async {
  await Future.delayed(Duration(seconds: 1));
  return 'Data loaded';
}

// Function that returns Future<void>
Future<void> saveData() async {
  await Future.delayed(Duration(seconds: 1));
  print('Data saved');
}

// Function that might throw
Future<String> riskyOperation() async {
  await Future.delayed(Duration(seconds: 1));

  if (DateTime.now().millisecond % 2 == 0) {
    throw Exception('Random error occurred');
  }

  return 'Success!';
}

// Without async/await - callback hell
void oldWay() {
  fetchUserName()
      .then((name) {
        print('User: $name');
        return fetchUserAge(name);
      })
      .then((age) {
        print('Age: $age');
        var name;
        return fetchUserEmail(name);
      })
      .then((email) {
        print('Email: $email');
      })
      .catchError((error) {
        print('Error: $error');
      });
}

FutureOr<dynamic> fetchUserEmail(name) {}

FutureOr<dynamic> fetchUserAge(String name) {}

// With async/await - much cleaner!
void modernWay() async {
  try {
    String name = await fetchUserName();
    print('User: $name');

    int age = await fetchUserAge(name);
    print('Age: $age');

    String email = await fetchUserEmail(name);
    print('Email: $email');
  } catch (error) {
    print('Error: $error');
  }
}
