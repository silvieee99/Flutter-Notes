void main() {
  //OOP- OBJECT ORIENTED PROGAMMING- TYPES; Polymorphism, Abstraction, Inheritance, Encapsulation
  //1. POLYMORPHISM
  Animal cat = Cat(); //cat is called an object
  cat.sounds();
  cat = Dog();
  cat.sounds();

  //2. ABSTRACTION
  /*Animal anim = Cat();
  anim.sound();
  Animal anim2 = Dog();
  anim2.sound();
  */

  //3. INHERITANCE
  //4. ENCAPSULATION

  //Mixin with a class
  //Objects is the base class of all objects in dart, Except null
  //Object jumping = Jumping();
  final jumping = Jumping();
  print(jumping.rh);

  //Extending a class
  final long_jump = Long_jump();
  print(long_jump.kkk);
}

class Animal {
  void sounds() {
    print('Animal making sounds');
  }
}

class Cat extends Animal {
  @override
  void sounds() {
    print('cat making sounds');
  }
}

class Dog extends Animal {
  @override
  void sounds() {
    print('dog making sounds');
  }
}

//Mixing doesn't imply a parent-child relationship like Class
//you can have multiple mixins
mixin sport {
  int rh = 223;
}

mixin dance {
  bool isDancing = false;
}

class Jumping with sport, dance {
  void fn() {
    print(rh);
  }
}

//you can use extend with the above class but not with mixing
class Long_jump extends Jumping {
  String kkk = 'Long jumps are not easy';
  void fns() {
    print(kkk);
  }
}

//CLASS MODIFIERS
/*Abstract class- cannot create objects,
abstract class Animal{}
Sealed Class- Can create objects,Only subclasses in the same file can extend/implement
sealed class Animal{}
Final CLass- Can create objects,No one can extend/implement
final class Animal{}
Base class - Can create objects, Cannot be implemented but can only be extended
//base class Animal{}
Interface Class -  It can be constructed, can only be implemented, not extended
Abstract Interface class Animal{}
Mixin class- you can use with keyword with this
mixin class Animal{}
*/
