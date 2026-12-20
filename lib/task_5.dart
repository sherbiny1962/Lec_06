
// Task 5:
import 'dart:math';


int doubleNumber(int x) => x *= 2;

num squareNumber(int x) => pow(x, 2);

List<int> processDoubleNumbers(List<int> x) {
  List<int> result = [];
  for(int i = 0; i < x.length; i++){
    result.add(doubleNumber(x[i]));
  }
  return result;
}

List<num> processSquareNumbers(List<int> x) {
  List<num> result = [];
  for(int i = 0; i < x.length; i++){
    result.add(squareNumber(x[i]));
  }
  return result;
}
// -------------------------------------------------------------------
