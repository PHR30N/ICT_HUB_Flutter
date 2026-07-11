const String seperator =  "-----------------------------------------------------";
abstract class Person{
  final String name;
  final int age;
  Person(this.name,this.age);
  void info(){} //abstraction
}

class Student extends Person{ //inheritance
  final int _grade; //encapsulation
  Student(super.name,super.age,this._grade);
  @override
  void info(){
    print("Nmae: ${name}\nAge: ${age}\nGrade: ${_grade}\n${seperator}");
  }
  set grade(int grade){
    if(grade >= 0 && grade <= 100){
    this.grade = grade;}
    else{
      print("Invalid Grade");
    }
  }
}

class Teacher extends Person{ //inheritance
  List<Student> _students; // composition
  Teacher(super.name,super.age,this._students);
  @override
  void info(){
    print("Nmae: ${name}\nAge: ${age}");
    this.studentsInfo();
  }
  void studentsInfo(){
    for(int i = 0; i<_students.length;i++){
      print("Student ${i+1}: ");
      _students[i].info();
      print(seperator);
    }
  }
}



