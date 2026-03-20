int totalCalls = 0;

void greet(){
  totalCalls++;
  print("Hello! Welcome to Dart programming!");
}

void introduce(String name, int age) {
  totalCalls++;
  print("My name is $name and I am $age years old");
}

int addNumbers(int a, int b) {
  totalCalls++;
  return a +b;
}

double calculateDiscount({
  required double price,
  double discount=0,
  double tax=0,
}) {
  totalCalls++;
  double finalPrice =
      price-(price*discount/100) + (price*tax/100);
  return finalPrice;
}

void main() {
  greet();
  greet();
  greet();

  introduce("Nurzhigit", 19);
  introduce("Takhmina", 20);
  introduce("Nurzh", 22);

  int sum=addNumbers(7, 6);
  print("Sum of number is $sum");
  double price1 = calculateDiscount(price: 120);
  print("Final price: $price1");
  double price2 = calculateDiscount(price:150 , discount:15);
  print("Final price: $price2");
  double price3 = calculateDiscount(price:200, discount: 20, tax:8);
  print("Final price: $price3");

  print("Total function calls: $totalCalls");
}