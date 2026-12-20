import 'dart:ffi';

import 'package:lec_6/task_1.dart' as task01;
import 'package:lec_6/task_3.dart' as task03;
import 'package:lec_6/task_2.dart' as task02;
import 'package:lec_6/task_4.dart' as task04;
import 'package:lec_6/task_5.dart' as task05;
import 'package:lec_6/task_6.dart' as task06;
import 'package:lec_6/task_7.dart' as task07;

// import 'dart:math';

void main() {
  // Task 1: Personal Greeting
  // Create a program that displays a welcome message for a user.
  // Requirements:
  // 1. Create a function called printWelcome that accepts a user's name and age.
  // 2. Print a message such as: Welcome Ahmed! You are 20 years old.
  // 3. Create another function called isAdult that accepts an age
  //    and returns true if the age is 18 or older, otherwise false.
  // 4. Call both functions from main() and display the results.

  print("task 01 :");
  String? name = "3esmat";
  int? age = -10;
  print(
    '${task01.printWelcome(name, age)}, you are ${(task01.isAdult(age) ?? false) ? "" : "not"} an adult',
  );
  print("--------------------------------------------------------------------");

  // Task 2: Mini Calculator
  // Create a simple calculator using separate functions.
  // Requirements:
  // 1. Create an add function that accepts two numbers and returns their sum.
  // 2. Create a subtract function that returns their difference.
  // 3. Create a multiply function that returns their product.
  // 4. Create a divide function that returns their division result.
  // 5. Make sure the division function handles division by zero.
  // 6. Test all four functions by calling them from main().

  print("task 02 :");
  double? s1 = 2, s2, s3 = 2.335466;
  void resultPrint(double? s1, double? s2) {
    print(
      'addition of $s1 & $s2 : ${double.parse((task02.add(s1, s2) ?? 0).toStringAsFixed(3))}',
    );
    print(
      "subtract $s1 & $s2 : ${double.parse((task02.subtract(s1, s2) ?? 0).toStringAsFixed(3))}",
    );
    print(
      "multiply $s1 by $s2 : ${double.parse((task02.multiply(s1, s2) ?? 0).toStringAsFixed(3))}",
    );
    print(
      "divide $s1 by $s2 : ${double.parse((task02.divide(s1, s2) ?? 0).toStringAsFixed(3))}",
    );
  }

  resultPrint(s1, s3);
  print('');
  resultPrint(s1, s2);
  print('');
  resultPrint(s2, s3);
  print('');
  resultPrint(s3, s1);
  print("--------------------------------------------------------------------");

  // Task 3: Shopping Bill Calculator
  // Create a function that calculates the final price of a shopping bill.
  // Requirements:
  // Create a function called calculateTotal that accepts:
  // * subtotal: The original shopping price.
  // * discount: An optional discount percentage with a default value of 0.
  // * tax: An optional tax percentage with a default value of 0.
  // The function should:
  // 1. Calculate the discount.
  // 2. Calculate the tax.
  // 3. Return the final price after applying both.
  // Call the function several times using different combinations of arguments.
  // Example calls:
  // calculateTotal(subtotal: 1000);
  // calculateTotal(
  //   subtotal: 1000,
  //   discount: 10,
  // );
  // calculateTotal(
  //   subtotal: 1000,
  //   discount: 10,
  //   tax: 14,
  // );

  print("task 03 :");
  print(task03.calculateTotal(subTotal: 1000));
  print(task03.calculateTotal(subTotal: 1000, discount: 20, tax: 10));
  print(task03.calculateTotal());
  print("--------------------------------------------------------------------");

  // Task 4: Student Marks Analyzer
  // Create a program that analyzes a student's exam marks.
  // Requirements:
  // Create the following functions:
  // 1. calculateAverage(List<double> marks) — returns the average mark.
  // 2. getHighestMark(List<double> marks) — returns the highest mark.
  // 3. getLowestMark(List<double> marks) — returns the lowest mark.
  // 4. countPassedStudents(List<double> marks, {double passMark = 50})
  //  — returns how many marks are equal to or greater than the passing mark.
  // In main():
  // * Create a list containing at least 6 marks.
  // * Call all four functions.
  // * Display their results.
  // Challenge: Make sure your program handles an empty list safely.

  print("task 04 :");
  List<double>? marks = [15, 30, 50, 80, 95, 67, 89];
  List<double>? markEmpty;
  task04.Calculations calc = task04.Calculations(marks);
  print(calc.getHighestMark);
  print(calc.getLowestMark);
  print(double.parse((calc.calculateAverage() ?? 0).toStringAsFixed(3)));
  print(calc.countPassedStudents(marks));

  print("--  Empty List  ----");
  task04.Calculations calcEmpty = task04.Calculations(markEmpty);
  print(calcEmpty.getHighestMark);
  print(calcEmpty.getLowestMark);
  print(double.parse((calcEmpty.calculateAverage() ?? 0).toStringAsFixed(3)));
  print(calcEmpty.countPassedStudents(markEmpty));
  print("--------------------------------------------------------------------");

  // Task 5: Number Processor
  // Create a program that processes a list of numbers using different operations.
  // Requirements:
  // 1. Create a function called doubleNumber that accepts an integer and returns its double.
  // 2. Create a function called squareNumber that accepts an integer and returns its square.
  // 3. Create a function called processNumbers that accepts:
  //    * A list of integers.
  //    * Another function that accepts an integer and returns an integer.
  // 4. Inside processNumbers, apply the received function to every number and
  //    return a new list containing the results.
  // 5. Test processNumbers using both doubleNumber and squareNumber.
  // Example:
  // List<int> numbers = [1, 2, 3, 4, 5];
  // // Expected results:
  // [2, 4, 6, 8, 10]
  // [1, 4, 9, 16, 25]
  // Challenge: Write one of your processing functions using Dart's arrow-function syntax.

  print("task 05 :");
  List<int> numbers = [5, 2, 6, 3, 8, 19, 55];
  print(task05.processDoubleNumbers(numbers));
  print(task05.processSquareNumbers(numbers));
  print("--------------------------------------------------------------------");

  // Task 6: Student Class
  // Create a class called Student.
  // Requirements:
  // 1. Add the following properties:
  //    * Name
  //    * Age
  //    * Grade
  //    * Create a constructor that initializes all three properties.
  // 2. In main(), create at least three different student objects.
  // 3. Print the information of each student by accessing their properties directly.

  print("task 06 :");
  task06.Student student1 = task06.Student('ahmed', 88, 41.5);
  task06.Student student2 = task06.Student('mona', 110, 77.5);
  task06.Student student3 = task06.Student('noha', 77, 90.5);
  student1.printInfo();
  student2.printInfo();
  student3.printInfo();
  print("--------------------------------------------------------------------");

  // Task 7: Product Inventory
  // Create a class called Product.
  // Requirements:
  // 1. Add the following properties:
  //    * name
  //    * price
  //    * quantity
  //    * category
  // 2. Create a constructor using named parameters.
  // 3. Make name, price, and quantity required.
  // 4. Give category a default value of "General".
  // 5. In main(), create at least three product objects.
  // 6. Print each product's information by accessing its properties directly.

  print("task 07 :");
  task07.Product product1 = task07.Product(name: 'grinding machine', price: 45.35, quantity: 5, category: 'tools');
  task07.Product product2 = task07.Product(name: 'T shert', price: 119.36, quantity: 3);
  task07.Product product3 = task07.Product(name: 'hate', price: 9.214, quantity: 8);
  product1.printInfo();
  product2.printInfo();
  product3.printInfo();

}
