//import 'dart:ffi';
void beginner() {
  //declaring a variable
  int phoneNumber = 1234567890;
  print(phoneNumber);
  print("Hi Silvia");
  //declaring a variable
  int firstValue = 10;
  int secondValue = 21;
  print(firstValue * secondValue);
  //declaring a variable
  double decimalValue1 = 0.22;
  double decimalValue2 = 0.44;
  print(decimalValue1 + decimalValue2);
  //declaring a variable
  String herqualitiees = "silviaIsPretty";
  print(herqualitiees);
  //declaring a variable
  bool isSilviaPretty = true;
  print(isSilviaPretty);
  print(firstValue.isOdd);
  //reassigning the value of firstValue
  firstValue = 100;
  firstValue += 10;
  print(firstValue);
  //reassigning the value of herqualitiees
  print(herqualitiees.length);
  //reassigning the value of herqualitiees
  herqualitiees = "silvia Is Confident";
  print(herqualitiees);
  //reassigning the value of herqualitiees and interopulation
  herqualitiees = '${herqualitiees} and Smart';
  print(herqualitiees);
  String text = "she is cute";
  print(text);
  //Multi-line sentence
  String sentence1 =
      """silvia here loves flutter its such a beautiful and cute language""";
  print(sentence1);
  //dynamic type- used to store different data types
  dynamic text1 = "fine girl";
  print(text1);
  text1 = 100;
  print(text1.runtimeType);

  var num1 = '10';
  final num2 = '10';
  const num3 = '10';

  print(num1);
  print(num2);
  print(num3);

  final value1 = DateTime.now();
  print(value1);
  //const value2 = DateTime.now();
  //print(value2);
}

void main() {
  //HOW TO PASS A NULL VALUE
  //you can pass a null value to a variable, but you cannot pass a null value to a final or const variable
  String? name2 = null;
  print(name2);
  int? age2 = null;
  print(age2);
  int? dogsAge;
  print(dogsAge);
  statement();
  print(silviieFlutterDev());
  print(figure());
  var figureValue = figure();
  print(figureValue.$2);
  var (dogssAge, bestFood, momAge, isShort, surname) = figure();
  print(dogssAge);
  print(bestFood);
  print(momAge);
  print(isShort);
  print(surname);

  int m = 33;
  printer(599, 'fish', m: m, k: 'miiiii', n: 'hiiii');

  final (num8, num10) = stuff();
  print(num8);
  print(num10);

  //CALLING A CLASS
  Food();
  print(Food());
  //calling variable inside a class
  print(Food().beans);
  print(Food().fig3);
  //string interopulation to add cm to the integer
  print('${Food().fig3}cm');
  //CALLING FUNCTION INSIDE A CLASS
  Food().drink();
  //storing the instance of a class in a variable
  //Declaring your own variable type 'Food'
  //Food food = Food();
  //Storing the class in a  variable
  final food = Food();
  //calling variable inside the class with the instance
  print(food.beans);
  //calling function inside the class with the instance
  food.drink();
  food.beans = 'carbs';
  print(food.beans);
  //Calling the private variable
  food.height;
  food.setHeight = 199999;
  print(food.height);
  //Calling the Static variable
  print(Oceans.momsName);
  print(Oceans.swim);

  print(Oceans.waistSizeCalculation());
}

//IF ELSE STATEMENT
void statement() {
  int drivingAge = 16;
  if (drivingAge >= 16) {
    print("get behind the wheel");
  } else {
    print("ILLEGAL");
  }

  //TERNARY OPERATOR
  String boyfriend = "Droid";
  String bf = boyfriend.startsWith('D') ? 'I Love You' : 'I dunno You';
  print(bf);

  //CASE STATEMENT
  switch (boyfriend) {
    case 'Droid':
    case "Droiddd":
    case "Droidddd":
      print("love you loads");
    default:
      print("He's a stranger");
  }

  //Exercise- SHIPPING COST CALCULATION
  /*Develop a program to calculate the shipping cost based on the destination zone 
  and the weight of the package  (You will be provided)
  Calculate the shipping cost according to these conditions;
  if the destination zone 'XYZ', the shipping cost is $5 per kilogram 
  if the destination zone 'ABC', the shipping cost is $7 per kilogram 
  if the destination zone 'PQR', the shipping cost is $10 per kilogram 
  if the destination zone is not 'XYZ', 'PQR' or 'ABC', display an error message
  */

  //USING IF STATEMENT TO SOLVE THIS
  String destinationZone = 'ABC';
  double shippingWeightinKg = 5;
  double cost = 0;
  if (destinationZone == 'PQR') {
    cost = shippingWeightinKg * 10;
    ;
  } else if (destinationZone == 'XYZ') {
    cost = shippingWeightinKg * 5;
    ;
  } else if (destinationZone == 'ABC') {
    cost = shippingWeightinKg * 7;
  } else {
    print('Invalid Destination Zone!');
    return;
  }
  //String Interopulation
  print('shippingcost:${cost}');

  //USING SWITCH STATEMENT TO SOLVE THIS
  switch (destinationZone) {
    case 'XYZ':
      print('shippingcost:${shippingWeightinKg * 5}');
    case 'ABC':
      print('shippingcost:${shippingWeightinKg * 7}');
    case 'PQR':
      print('shippingcost:${shippingWeightinKg * 10}');
    default:
      print('Invalid Destination Zone!');
  }

  //LOOPS
  //FOR LOOP
  // for (init; condition; increment/decrement){}
  /*i=0 means i starts from 0
  i++ means i=i + 1
  i+=2 means i=i + 2
  i-- means i=i-1*/
  for (int i = 0; i <= 10; i += 2) {
    String hi = 'Hiyaaa Travis';
    print(hi.substring(1, 5));
    print('Hiyaaa Travis ${i + 1}');
  }

  // Example; Printing out each letter in this word
  //int i = 0; means “create a number variable called i, and set its value to 0."
  String myName = 'Silvia';
  for (int i = 0; i < myName.length; i++) {
    print(myName[i]);
  }

  //WHILE LOOP
  //REWRITING THE ABOVE USING WHILE LOOP
  int i = 0;
  while (i < myName.length) {
    print(myName[i]);
    i = i + 1;
  }

  //DO WHILE LOOP
  /*String myGirl = 'Silviee';
  //int i = 0;
  do {
    print(myGirl[i]);
    i++;
  } while (i < myGirl.length);
  */
}

// HOW TO DECLARE A FUNCTION
String silviieFlutterDev() {
  return 'Well done Silvia';
}

(int, String, int, bool, String) figure() {
  return (10, 'Rice', 34, false, 'uzie');
}

//A void function doesn't return anything but it prints statements
//int?l makes the value null, whether you pass in a value or not, it doesn't give an error
//REQUIRED AND POSITIONAL ARGUMENTS
//A positional argument can't come after a required argument, only before it
void printer(
  int gh,
  String jj, {
  required int m,
  required String k,
  int? l,
  required String n,
}) {
  print(m);
  print(l);
}

//HOW TO PASS RECORD
(int, String) stuff() {
  return (44, 'fourty-four');
}
//CALLING A FUNCTION INSIDE ANOTHER FUNCTION

//ARROW FUNCTION
void action() => print("wassup");

// ANONYMOUS FUNCTION- functions that don't have any name but behave like a function
//Example;
// (){print('Hiiiiii');}
class Food {
  String beans = 'protein';
  int fig3 = 36; //cm
  //A function inside of a class is called a method
  void drink() {
    print('my fav drink is apple juice');
  }

  bool isFood() {
    return false;
  }

  //Private variables
  //You can make Classes, functions, and strings private by addding underscore_ before their names
  /*class _person {
  string _personalIsh;

  void _round() {}
}*/

  int _height = 123; // Private variables are private to a file not class
  int _width = 2888;
  //SETTERS AND GETTERS - A getter is used with a setter
  //Getter
  int get width => _width;
  int get height => _height; //Can also be written this way;
  //int get height{return _height;}
  //Setter
  set setHeight(int h) {
    _height = h;
  }
}

//STATIC FUNCTION,CLASS AND VARIABLE

//static Variable
class Oceans {
  Oceans() {
    print('Constructor called');
  }
  //static Variable
  static String momsName = 'Joy';
  static int swim = 13;

  //Static function
  //If you want to return a static variable in a function- both the variable and fucntion have to be static
  static int waistSize = 3311;
  static int waistSizeCalculation() {
    return waistSize;
  }
}
