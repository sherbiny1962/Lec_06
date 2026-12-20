
// Task 4:
import 'dart:math';

class Calculations{
  List<double>? marks;
  Calculations(this.marks);

  double? get getHighestMark =>  (marks == null || marks!.isEmpty) ? null : marks!.reduce(max);
  double? get getLowestMark => (marks == null || marks!.isEmpty) ? null : marks!.reduce(min);

  double? calculateAverage(){
    double? sum = (marks == null || marks!.isEmpty) ? null : marks!.reduce((a, b) => a + b);
    return (sum ?? 0) / (marks?.length ?? 1);
  }
  
  int? countPassedStudents(List<double>? marks){
    List<double>? passedStudents = (marks == null || marks.isEmpty) ? null : 
                                    marks.where((marks) => marks >= 50).toList();
    return passedStudents?.length;
  }

}

// -------------------------------------------------------------------