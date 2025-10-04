void main() {
  //final car = Car(); 
  // Car car = Car();
  // You can declare the variable this way because car extends from vehicle
  Vehicle car = Car();
  //Use car as car to print properties of car
  print((car as Car).noOfWheels);
  print(car.noOfWheels);
  //car.accelerate();
  //print(car.noOfWheels);
  //Truck truck = Truck();
  final truck = Truck();
  print(truck.isEngineWorking);
}

//INHERITANCE
//Extends keyword in flutter is used to denote inheritance
/*class MotorCar {
  void accelerate() {
    print('accelerating');
  }
}*/

class Vehicle {
  int noOfWheels = 10;
  bool isEngineWorking = false;
  bool isLightOn = true;
  void accelerate() {
    print('accelerating');
  }
}

//Car and Truck are taking properties of class vehicle that's why we use extend
//Multiple inheritance is not allowed in dart

/*
class Car extends Vehicle {
  int noOfWheels = 4;
  bool isEngineWorking = true;
  bool isLightOn = true;
  void accelerate() {
    print('accelerating the Car');
  }
}
*/
//Take out the extend feature and replace it with implement because with this you can override the properties of the head class 'Vehicle' and set your own property.

class Car implements Vehicle {
  @override
  int noOfWheels = 4;
  @override
  bool isEngineWorking = true;
  @override
  bool isLightOn = true;
  @override
  void accelerate() {
    print('accelerating the Car');
  }
}

//You can use both extend and implement property in one class, illustrating it below;
/*class Car extends MotorCar implements Vehicle {
  @override
  int noOfWheels = 4;
  @override
  bool isEngineWorking = true;
  @override
  bool isLightOn = true;
  @override
  void accelerate() {
    print('accelerating the Car');
    print(isEngineWorking);
    print(isLightOn);
  }
}*/

class Truck implements Vehicle {
  @override
  int noOfWheels = 8;
  @override
  bool isEngineWorking = true;
  @override
  bool isLightOn = true;
  @override
  void accelerate() {
    print('accelerating the Truck');
  }
}

class Bike implements Vehicle {
  @override
  int noOfWheels = 2;
  @override
  bool isEngineWorking = true;
  @override
  bool isLightOn = true;
  @override
  void accelerate() {
    print('accelerating the Bike');
  }
}

//ABSTARCT CLASS - here you can call out a function without the use of parentheses;
/*abstract class Vehicle {
  void accelerate();
}*/

//OBJECT ORIENTED PROGRAMMING
