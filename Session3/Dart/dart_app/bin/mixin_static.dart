mixin Addition{
  double Add( double num1, double num2){
    return num1 + num2;
  }
}

mixin Subtraction{
  double Sub(double num1, double num2){
    return num1 - num2;
  }
}

class Calc with Addition, Subtraction{
  final double num1;
  final double num2;
  static const double pi = 3.14; // Static
  Calc(this.num1, this.num2);
  
  void calc(){
    print("Sum: ${Add(num1,num2)}, Difference: ${Sub(num1,num2)}");
  }
}