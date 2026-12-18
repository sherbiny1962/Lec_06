
// Task 4:
import 'dart:math';

class calculations{
  List<double> marks;
  calculations(this.marks);

  double get getHighestMark => marks.reduce(max);
  double get getLowestMark => marks.reduce(min);
  double calculateAverage(){
    double sum = marks.reduce((a, b) => a + b);
    return sum / marks.length;
  }
  
  int countPassedStudents(List<double> marks){
    List<double> passedStudents = marks.where((marks) => marks >= 50).toList();
    return passedStudents.length;
  }

}

// -------------------------------------------------------------------