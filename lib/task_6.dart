import 'dart:async';

class Student {
  String name;
  int age;
  double grade;
  Student(this.name, this.age, this.grade);

  void printInfo() {
    print('name : $name, age : $age, grade : $grade');
  }
}
