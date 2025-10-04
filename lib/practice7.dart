//EXCEPTION HANDLING
void main() {
  //Exception handling is making sure the code continues to run regardless of
  //if an error was thrown, it ensure that the code continues running
  print(10 ~/ 3);
  print(10 / 0);
  //to skip the error message thrown, add the code that's throwing the error inside try and catch
  //e stands for exception
  //You can add finally block but it's optional
  //on catch Exception(e) {} - On helps us catch a specific kinda exception
  try {
    print(10 ~/ 0);
  } catch (e) {
    print(e);
  } finally {
    print('FINALLY BLOCK EXECUTED');
  }

  print('silvia');
}
