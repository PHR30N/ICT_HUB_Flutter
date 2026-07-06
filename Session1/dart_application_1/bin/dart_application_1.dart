import 'dart:ffi';

import 'package:args/args.dart';

const String version = '0.0.1';

ArgParser buildParser() {
  return ArgParser()
    ..addFlag(
      'help',
      abbr: 'h',
      negatable: false,
      help: 'Print this usage information.',
    )
    ..addFlag(
      'verbose',
      abbr: 'v',
      negatable: false,
      help: 'Show additional command output.',
    )
    ..addFlag('version', negatable: false, help: 'Print the tool version.');
}

void printUsage(ArgParser argParser) {
  print('Usage: dart dart_application_1.dart <flags> [arguments]');
  print(argParser.usage);
}

void main(List<String> arguments) {
  final ArgParser argParser = buildParser();
  try {
    final ArgResults results = argParser.parse(arguments);
    bool verbose = false;

    // Process the parsed arguments.
    if (results.flag('help')) {
      printUsage(argParser);
      return;
    }
    if (results.flag('version')) {
      print('dart_application_1 version: $version');
      return;
    }
    if (results.flag('verbose')) {
      verbose = true;
    }

    // Act on the arguments provided.
    print('Positional arguments: ${results.rest}');
    if (verbose) {
      print('[VERBOSE] All arguments: ${results.arguments}');
    }
  } on FormatException catch (e) {
    // Print usage information if an invalid argument was provided.
    print(e.message);
    print('');
    printUsage(argParser);
  }
    
  session1();



}
void session1(){
  //Q3
  //1. String studentName = “Mohamed”;
  int age = 20;
  //2. Create a String variable called studentName.
  String studentName = "Mohamed";
  // 3.	Create a bool variable called isStudent.
  bool isStudent = true;
  //4.	Create a double variable called salary.
  double salary = 20.245;
  //5.	Create a List of three names.
  List<String> l1 = ["Mohamed", "Mohamed", "Mohamed"];
  //6.	Create a Map containing: name, age, city
  Map data = {"name": "Mohamed", "age":20, "City":"Alexandria"};

  //Q4
  //3.	Write one example using var.
  var vv  ='Mohamed';
  //4.	Write one example using dynamic.
  dynamic vd = 'Mohamed';

  //Q5
  //4.	Write one example using final.
  final int f = 10;
  //5.	Write one example using const.
  const double pi = 3.14;

  //Q6
  //1.	Create a List of five cities.
  List<String> cities = ["Alex", "Cairo", "Aswan", "Paris", "London"];
  //2.	Add one city.
  cities.add("Giza");
  //3.	Remove the third city.
  cities.removeAt(2);
  //4.	Insert a city at index 2.
  cities.insert(2, "Suez");
  //5.	Print the first item.
  print(cities.first);
  //6.	Print the last item.
  print(cities.last);
  //7.	Print the length of the List.
  print(cities.length);
  //8.	Check if the List contains "Cairo".
  print(cities.contains("Cairo"));
  //9.	Sort the List.
  cities.sort();
  print(cities);
  //10.	Clear the List.
  cities.clear();
  print(cities);

  //Q7
  //1.	Use map()
  List<int> l2 = [1,4,6];
  print(l2.map((e) => e * 8));
  //2.	Use where()
  print(l2.where((e) => e < 3));
  //3.	Use any()
  print(l2.any((n)=> n>3));
  //4.	Use every()
  print(l2.every((e) => e < 13));
  //5.	Use forEach()
  l2.forEach((e) =>print(e));

  //Q8
  //1.	Create a Student Map containing: name, age, grade
  Map student = {"name": "Mohamed", "age":20, "grade":"A+"};
  //2.	Print the student's name.
  print(student["name"]);
  //3.	Update the age.
  student["age"] = 21;
  //4.	Add a new key called address.
  student["address"] = "Alex";
  //5.	Remove grade.
  student.remove("grade");
  print(student);

  //Bonus 1
  int num = 2;
  double d = 3.53;
  String v1 = "V1";
  bool istrue = false;
  List<int> l10 = [532,56,12];
  Map<int,dynamic> m10 =  {1:10,2:32,23:51};
  var v3 = 13;
  dynamic v2 = 38.21;
  const int a1 = 31;
  final double a2 = 42;
  l10.add(5434);
  l10.insert(3, 1);
  print(l10);

  //Bonus 2
  List<dynamic> students = [{"name":"s1","grade":80},{"name":"s2","grade":50},{"name":"s3","grade":90}];
  students.forEach((e){print(e["name"]);});
  students.add({"name":"s4","grade":87});
  students.removeAt(2);
  print(students);

}