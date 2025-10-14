//EXTENSIONS
void main() {
  String motivation = 'one step at a time';
  //converting the first letter of the first word of the string to uppercase
  //motivation = motivation[0].toUpperCase() + motivation.substring(1);
  motivation = motivation.capitalizeFirstLetter();
  print(motivation);
  String friendsName = 'adam';
  String friendsName2 = 'bolu';
  friendsName = friendsName.capitalizeFirstLetter();
  friendsName2 = friendsName2.capitalizeFirstLetter();
  print(friendsName);
  print(friendsName2);
}

//if you want to implement this to many names, instead of doing it manually, use extensions
extension CapitalizeFirstLetter on String {
  String capitalizeFirstLetter() {
    return this[0].toUpperCase() + substring(1);
  }
}

//Extensions are a great way to reduce your code & reduce the complexity of your program

//test commit
