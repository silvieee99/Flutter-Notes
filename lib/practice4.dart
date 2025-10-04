//abstract class Creature {}
sealed class Creature {}
//Sealed class is similar to abstract class because it cannot be constructed, but final class can be constructed

class Human implements Creature {}

class Rat implements Creature {}

class Goat extends Creature {}

void main() {
  Creature creature = Rat();
  switch (creature) {
    case Human():
      print('Human');
    case Rat():
      print('Rat');
    case Goat():
      print('Goat');
    /*break;
    default:*/
  }
  //LISTS
  //This code passes someone's score in each subject
  List marks = [10, 20, 90, 'Hi', true];
  //if you want only integers to be returned in the list, indicate it this way;
  //List<int> marks = [10, 20, 90, 'Hi', true];
  //You can also use 'Objects' because it accepts all datatypes
  //List<Object> marks = [10, 20, 90, 'Hi', true];

  print(marks);
  print(marks[4]);
  print(marks[1]);
  //Using generics (<>)with a class
  //final students = Students<String>(10, 'Jules');
  //final students = Students<String>('Jules');
  //print(students.studentNames);
  //print(students.testScores);
  final charlesStudent = Students('Charles', 49);
  List<Students> studentss = [
    Students('Adam', 10),
    Students('Bill', 40),
    charlesStudent,
    charlesStudent,
    charlesStudent,
  ];
  print(studentss);
  print(studentss[2].studentNames);
  //How to reassign value in lists
  studentss[1] = Students('Daniel', 60);
  print(studentss);
  //Add new value in lists
  studentss.add(Students('Evans', 80));
  //use .insert as positional argument to know the exact spot you'll add a new student
  studentss.insert(1, Students('Femling', 100));
  print(studentss);
  //To remove a student class
  studentss.remove(charlesStudent);

  print(studentss);

  //FILTER STUDENTS WHO SCORED ABOVE 20
  // 1. Create an empty list where they will be stored
  // 2. Run a for loop
  // 3. Check if student grade is more than 20
  // 4. If true, Add student to new list
  // 5. print list outside of the for loop
  /* List<Students> filteredStudents = [];
  for (int i = 0; i < studentss.length; i++) {
    if (studentss[i].testScores >= 20) {
      filteredStudents.add(studentss[i]);
    }
    print(filteredStudents);
  }*/
  //USING A FOR IN LOOP- An alternative way to filter students who scored above 20
  /*for (final student in studentss) {
    if (student.testScores >= 20) {
      filteredStudents.add(student);
      print(filteredStudents);
    }
  }*/
  //You can also do this using 'Where', but you wont be getting a list towards the ending but an iterable, then you will have to convert it to list using toList()
  final filteredStudents = studentss.where(
    (student) => student.testScores >= 20,
  );
  print(filteredStudents.toList());
  //You can reverse the order of the list
  print(studentss.reversed.toList());
  //how to convert an existing List to a set
  print(studentss.toSet());

  //A SET REMOVES ALL THE DUPLICATE ELEMENT IN A LIST
  /*Set<Students> studentss = {
    Students('Adam', 10),
    Students('Bill', 40),
    charlesStudent,
    charlesStudent,
    charlesStudent,
  };*/
}

//Using generics (<>)with a class
/*class Students<String> {
  final int testScores;
  final String studentNames;
  Students(this.testScores, this.studentNames);
}*/

/*class Students<T> {
  //final T testScores;
  final T studentNames;
  //Students(this.testScores, this.studentNames);
  Students(this.studentNames);
  @override
  String toString() => 'Student:$studentNames';

  //you can also use generics with functions
  void setName(T studentNames) {
    print('New name: $studentNames');
  }
}*/

class Students {
  //final T testScores;
  final String studentNames;
  final int testScores;
  Students(this.studentNames, this.testScores);
  @override
  String toString() => 'Student:$studentNames';

  //you can also use generics with functions
  /*void setName(T studentNames) {
    print('New name: $studentNames');
  }*/
}
