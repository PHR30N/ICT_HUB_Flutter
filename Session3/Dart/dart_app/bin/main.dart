import 'inheritance.dart';
import 'mixin_static.dart';




void main(){
  Calc calc = Calc(4.3, 2.7);
  calc.calc();
  print(Calc.pi);
  List<Student> students = [Student("Mohaamed", 14, 56),
  Student("Ahmed", 19, 68),
  Student("Mahmoud", 10, 86)];
  Person teacher = Teacher("Wael", 30, students); //polymorphism
  students[0].info();
  teacher.info();

}