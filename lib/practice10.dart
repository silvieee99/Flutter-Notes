//STREAMS - An aSYNC generator
import 'dart:async';

void main() async {
  countDown();
  //This will print only the first value
  //print(await countDown().first);
  //But we need to print each value one at a time nt all at once
  /* countDown().listen(
    (val) {
      print(val);
    },
    onDone: () {
      print('I AM DONE COUNTING YOUR NUMBERS');
    },
  ); */
}

//This prints a countdown from 5 to 1
//whenever you use async*, you have  to add a stream. Use yield instead of print/return. You can also use await with async*
/* Stream<int> countDown() async* {
  for (int i = 5; i > 0; i--) {
    yield i;
    await Future.delayed(Duration(seconds: 1));
  }
} */
//use a controller to stop it from counting endlessly
//a streamcontroller adds value to a stream, also modifies a stream, pauses a stream etc
void countDown() {
  final controller = StreamController<int>();
  controller.sink.add(20);
  controller.sink.add(30);
  controller.sink.add(40);
  controller.sink.add(50);
  controller.sink.add(60);
  controller.sink.add(70);
  //whenever you're done adding values, it's goood to close your sink
  controller.sink.close();
  //controller.sink.addError('HEY ERROR!!!!');

  controller.stream.listen(
    (val) {
      print(val);
    },
    onError: (err) {
      print(err);
    },
  );
  //Also close the controller and sink
  controller.close();

  /* Stream<int> countDown() {
  //import dart library to have access to stream controller
  final controller = StreamController<int>();
  controller.sink.add(1);
  //This adds value to the stream
  controller.stream.listen((val) {
    print(val);
  }); */
  /* return Stream.periodic(Duration(seconds: 1), (val) {
    return val; 
  }); */
}
