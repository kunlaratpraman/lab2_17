class Drink{
  late String dinkName;
  late double pricePerCup;
  late double quantity;
  double discount = 0;

  Drink(this.dinkName,this.pricePerCup,this.quantity);

  double calculateTotal(){
    double total = pricePerCup * quantity;
    return total;
  }
  double calculateDiscount(){
    double total = pricePerCup * quantity;
    if (total > 5){
      discount = total * 0.15;
    }
    else {
      discount = total * 0;
    }
    return discount;
  }
  double calculateNetPrice(){
    double total = pricePerCup * quantity;
    double totalNet = total - discount;
    return totalNet;
  }
}
void main(){
  Drink d1 = Drink("ชาไทย",45,6);

  print(d1.dinkName);
  print(d1.pricePerCup);
  print(d1.quantity);

  print(d1.calculateTotal());
  print(d1.calculateDiscount());
  print(d1.calculateNetPrice());
}