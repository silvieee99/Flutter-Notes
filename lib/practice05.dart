//MAP
//Note that you cannot have two keys of the same value in maps, if you do, one relpace the other
void main() {
  Map<String, int> passengersDetailA = {
    'zoe': 22,
    'jenny': 45,
    'arya': 12,
    'charlotte': 18,
    'margaret': 27,
  };

  //LIST OF MARKS- Multiple maps to be stored in a list
  //Note that in a list, you can pass a map. And in a map, you can pass a list
  List<Map<String, int>> passengersDetail = [
    {'zoe': 21, 'jenny': 46, 'arya': 16, 'charlotte': 20, 'margaret': 29},
    {'zoe': 24, 'jenny': 47, 'arya': 17, 'charlotte': 22, 'margaret': 39},
    {'zoe': 29, 'jenny': 48, 'arya': 18, 'charlotte': 24, 'margaret': 49},
    {'zoe': 55, 'jenny': 49, 'arya': 19, 'charlotte': 26, 'margaret': 59},
    passengersDetailA,
  ];
  //TO PRINT CONTENT OF list of MARKS
  //use Tolist to convert to a list because it will be printing an iterable
  passengersDetail.map((e) {
    print(e);
  }).toList();
  print(passengersDetailA['arya']);

  //ADDING VALUE TO A MAP
  passengersDetailA['amarachi'] = 24;
  print(passengersDetailA);

  //ALTERNATIVE WAY OF ADDING VALUE TO A MAP
  passengersDetailA.addAll({'sully': 35, 'penelope': 37});
  //ANOTHER WAY TO ADD VALUE IN A MAP
  //1. store all new values you wanna add in a variable
  final anotherPassengerDetail = {'chioma': 4, ' ada': 8, 'onyindamola': 14};
  //2.then call it this way
  passengersDetailA.addAll(anotherPassengerDetail);
  print(passengersDetailA);
  //HOW TO REMOVE A VALUE FROM MAP
  passengersDetailA.remove('arya');
  print(passengersDetailA);
  //ITERATING VALUE IN MAPS

  //UPDATING VALUE IN A MAP
  passengersDetailA['charlotte'] = 30;
  //Pass a value to see if it's in the map or not
  //if you pass a value that exists in the map, it will check whether its even or not
  if (passengersDetailA['eve'] == null) {
    print('key does not exist');
  } else {
    print(passengersDetailA['eve']!.isEven);
  }
  //
  passengersDetailA.forEach((key, value) {
    print('$key:$value');
  });
}

class Passengers {
  final String passengersName;
  final int passengersAge;
  Passengers(this.passengersAge, this.passengersName);
}
