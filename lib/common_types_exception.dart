void demonstrateCommonExceptions() {
  // 1. FormatException - parsing fails
  try {
    int number = int.parse('not_a_number');
  } catch (e) {
    print('FormatException: $e');
  }

  // 2. RangeError - index out of bounds
  try {
    List<String> fruits = ['apple', 'banana'];
    print(fruits[5]); // Index doesn't exist
  } catch (e) {
    print('RangeError: $e');
  }

  // 3. ArgumentError - invalid argument
  try {
    String result = 'hello'.substring(-1, 10);
  } catch (e) {
    print('ArgumentError: $e');
  }

  // 4. StateError - object in wrong state
  try {
    List<int> numbers = [];
    int first = numbers.first; // List is empty
  } catch (e) {
    print('StateError: $e');
  }

  // 5. TypeError - wrong type used
  try {
    dynamic value = 'hello';
    int number = value as int; // Cannot cast String to int
  } catch (e) {
    print('TypeError: $e');
  }
}
