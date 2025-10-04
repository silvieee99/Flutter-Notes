//CREATING RECORDS
//records don't have any setters because they are immutable
void main() {
  /* final records = (sellerNumber: 10, isAvailable: true, 'Travis the crazy dog');
  print(records.$1); */
  //REcords are type safe, if you are reassigning variables, you will have to add in the same order
  var records = (sellerNumber: 10, isAvailable: true, 'Travis the crazy dog');
  records = (sellerNumber: 23, isAvailable: false, 'Alive');
  print(records);

  //Null records
  (int, String)? records2 = (1000, 'Alexandra');
  print(records2);
  records2 = null;
  print(records2);

  //EQUALITY OF RECORDS
  ({int bn, int kl, int kh}) records3 = (bn: 22, kl: 35, kh: 50);
  //({int ba, int kl, int kh}) records4 = (bn: 22, kl: 35, kh: 50);
  ({int bn, int kl, int kh}) records4 = (bn: 22, kl: 35, kh: 50);
  //You can't compare two records unless the two variable names are the same
  records3 = records4;
  //You can store records in list
  final records5 = [1, 2, 3, 4, 5, 6, 7, 8, 9];
  //final records6 = [1];
  //final [aa, bb, cc] = records5;
  //final [aa, bb, cc, ...] = records5;
  //Storing some values in a separate independent  array
  //final [aa, bb, cc, ...dd] = records5;
  //Add underscore to neglect a value
  final [aa, _, cc, ...dd] = records5;
  //print('$aa $bb $cc $dd ');
  print('$aa  $cc $dd ');

  jsonrecord();
}

void jsonrecord() {
  final jsoned = {
    "id": 1,
    "name": "Leanne Graham",
    "username": "Bret",
    "email": "Sincere@april.biz",
  };
  //TO AVOID ERROR BELOW, ADD THE CODE BELOW TO AN IF CONDITION -  CASE STATEMENT
  /* if (jsoned case {
    'id': int id,
    'name': String name,
    'username': String username,
    'email': String e,
  }) {
    print(id);
    print(name);
    print(username);
    print(e);
  } else {
    print('incorrect json');

  }
 */
  //REWRITE THE ABOVE CODE USING SWITCH STATEMENT
  switch (jsoned) {
    case {
      'id': int id,
      'name': String name,
      'username': String username,
      'email': String e,
    }:
      print(id);
      print(name);
      print(username);
      print(e);

    default:
      print('incorrect json');
  }
}
    

  
  //final {"id": id, "name": name, "username": username, "email": e} = jsoned;
  /* print(id);
  print(name);
  print(username);
  print(e); */


