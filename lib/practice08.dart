//FUTURES (PROMISES)
//In futures, you'll be contating external APIS
//Async requires you to use await, but whenever you use .then, you can't use async
/* convert to main function to async, so that you can have access to 
the future function when you call it giveResultAfter2seconds() */
//only when you mark a function body with async that await is allowed
/* void main() async {
  print('Hey');
  print('Hello');
  print('Heyyyy wassup');

  final result = await giveResultAfter2seconds();
  print(result);
} */
//You can rewrite the above code this way, instead of using async & await

void main() {
  print('Hey');
  print('Hello');
  print('Heyyyy wassup');
  //al result = giveResultAfter2seconds()
  giveResultAfter2seconds().then((val) {
    print(val);
  });
  //print(result);
}
//FUTURE MUST ALWAYS GO HAND IN HAND WITH ASYNC
/* Future<String> giveResultAfter2seconds() async {
  return 'Heyyyy wassup';
} */

// If you don't want to use Async, wrap the return in future
Future<String> giveResultAfter2seconds() {
  return Future.delayed(Duration(seconds: 5), () async {
    return 'Heyyyy wassup!!!!';
  });
}
