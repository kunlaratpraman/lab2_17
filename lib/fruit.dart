class Fruit{
  late String fruitName;
  late double pricePerKg;
  late double weight;
  double discount = 0;
    //รับค่า
  Fruit(this.fruitName, this.pricePerKg, this.weight);

  double calculateTotal(){
    double total = pricePerKg*weight;
    return total;
  }
  double calculateDiscount(){
    double total = pricePerKg*weight;
    if (total >= 500) {
      discount = total * 0.1;
    }
    else {
      discount = total * 0;
   }
    return discount;
  }
  double calculateNetPrice(){
    double total = pricePerKg*weight;
    double totalNet = total - discount;
    return totalNet;
  }
}
void main(){
  Fruit f1 = Fruit("ทุเรียน",220,3);
  Fruit f2 = Fruit("ลิ้นจี่",120,5);
  Fruit f3 = Fruit("มะม่วง",150,6);

  print(f1.fruitName);
  print(f1.pricePerKg);
  print(f1.weight);

  print(f1.calculateTotal());
  print(f1.calculateDiscount());
  print(f1.calculateNetPrice());
}