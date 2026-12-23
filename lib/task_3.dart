
// Task 3:
double calculateTotal ({double? subTotal, double? discount, double? tax}){
  if(subTotal == null)return -1;
  double totalDiscount =  subTotal * ((discount ?? 0) / 100);
  double totalTax =  subTotal * ((tax ?? 0) / 100);
  return (subTotal - totalDiscount + totalTax);
}
// -------------------------------------------------------------------
