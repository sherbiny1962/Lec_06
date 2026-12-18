int calculate() {
  return 6 * 7;
}

// -------------------------------------------------------------------
// Task 1:
bool ? isAdult (int ? age){
  return (age ?? 0) <= 18 ? false : true;
}

String printWelcome (String? name, int? age){
  age = (age ?? 0) < 0 ? 0 : age;
  return 'Welcome ${name ?? 'anonymous'}! You are ${age ?? 0} years old';
}
// -------------------------------------------------------------------
