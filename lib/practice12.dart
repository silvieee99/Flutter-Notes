//GETTING ELEMENTS OF A CLASS
void main() {
  //This was how it was done in the older versions of dart
  final humann = Humann('two', 32);
  //recent version
  final Humann(:limbs, :teeth) = humann;
  print(limbs);
  print(teeth);
  listextra();
  switchVariable();
}

class Humann {
  final String limbs;
  final int teeth;
  Humann(this.limbs, this.teeth);
}

void listextra() {
  //checking for two values
  List<String> listItems = ['hi', 'man'];
  int index = 2;
  switch (listItems) {
    case ['hi' || 'HI', 'man' || 'MAN'] when index == 2:
      print('dude');
    default:
      print('brother');
  }
}

//YOU CAN USE SWITCH CASE TO ASSIGN VARIABLES

void switchVariable() {
  int firstPage = 0;
  int lastPage = 1;
  final book = switch (lastPage) {
    0 => 'click here',
    //1 => 'click me',
    1 when firstPage == lastPage => 'click me',
    _ => 'none',
  };
  print(book);
}
