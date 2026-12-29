import 'dart:collection';

void main(List<String> arguments) {
  const motherFuck = "Fucking piece of shit";
  const nulVar = null;

  var intList = <int>[];
  // Set<double> doubSet;

  var data = {'name': 'John Doe', 'occupation': 'gardener'};
  print(data);

  var fruit = SplayTreeMap<int, String>();
  fruit[0] = 'Banana';
  fruit[5] = 'Plum';
  fruit[6] = 'Strawberry';
  fruit[2] = 'Orange';
  fruit[3] = 'Mango';

  var test; // hover and the type is dynamic

   var f1 = {1: 'Apple', 2: 'Orange'};
  var f2 = {3: 'Banana'};
  var f3 = {4: 'Mango'};
  var fruit2 = {0: 'ers ers'}..addAll(f1)..addAll(f2)..addAll(f3);
  print(fruit2);


  fruit.forEach((key, val) => print('{key: $key, value: $val}'));

  // var sortedByValue = SplayTreeMap<int, String>.from(
  //     fruit, (key1, key2) => fruit[key1].compareTo(fruit[key2]));
  //     print(sortedByValue);

  print("$intList int list");
  // intList.add(1);

  int num = 1;
  double dou = 1.1;
  String s = "sss";
  dynamic idk = "111";
  var test = "idk";

  int? someValue = 10;
  int anotherVal = someValue;

  print(anotherVal);

  print(nulVar);

  List<dynamic> numss = [1, 2, 3, 4, 5];
  List<dynamic> nums = [1, 2, 3, 4, 5];
  // for loop
  for (var i in nums) {
    if (i == num) {
      print("$num is the number from the variable");
    } else {
      print(i);
    }
  }

  for (int i = 0; i <= 10; i++) {
    print("$i times");
  }

  if (arguments.isEmpty) {
    print("This is fucking shit");
  } else if (arguments.first == "motherFuck") {
    print(
      "This is a French technique called le bullshit, $motherFuck interpolation fucking shit",
    );
  } else if (arguments.first == 'search') {
    // Add this new block:
    final inputArgs = arguments.length > 1 ? arguments.sublist(1) : null;
    searchWikipedia(inputArgs);
  } else {
    printUsage();
  }

  print('Hello world mother fucker!');

  // create student object
  var newStudent = Student("chanchhay", 21, 1.75);
  // var newStudent2 = new Student.empty();
  var newDefaultStu = Student();

  newStudent.printStudentInfo();
  newDefaultStu.printStudentInfo();
  // newStudent2.printStudentInfo();

  print(newStudent.studentAge);
}

void searchWikipedia(List<String>? arguments) {
  // Add this new function and add ? to arguments type
  print('searchWikipedia received arguments: $arguments');
}

void printUsage() {
  // Add this new function
  print(
    "The following commands are valid: 'help', 'version', 'search <ARTICLE-TITLE>'",
  );
}

class Student {
  String name;
  int age;
  double height;

  // Student(this.name, this.age, this.height);

  // named constructor
  // Student.empty() : name = "Unknown", age = 0, height = 0;

  //default valued constructor
  Student([this.name = "default", this.age = 0, this.height = 0]);

  String get studentName {
    return name;
  }

  int get studentAge {
    return age;
  }

  double get studentHeight {
    return height;
  }

  set studentName(String name) {
    this.name = name;
  }

  set studentAge(int age) {
    this.age = age;
  }

  set studentHeight(double height) {
    this.height = height;
  }

  void printStudentInfo() {
    print("student name is $name");
    print("student age is $age");
    print("student height is $height");
  }
}
