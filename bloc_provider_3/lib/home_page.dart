import 'package:flutter/material.dart';
import 'package:flutter_application_1/cubit/counter_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    // No, it does not rebuild anything by itself.
    // This line simply retrieves the instance of CounterCubit that was provided earlier with BlocProvider:
    // This line gets Re-executes on rebuild

    // here new instance is not created when reexecute
    // Even if this line is re-executed during a rebuild (e.g. after setState()), it doesn’t create a new object, it just grabs the same one from the context.
    final countercubit = BlocProvider.of<CounterCubit>(context);

    //     "Here, a new instance is created every time when re-executed."

    // This creates a brand-new CounterCubit object each time it's called.

    // If it's inside the build() method, that means every rebuild (every setState()) creates a new cubit.

    // These instances are not managed by BlocProvider, and they are not automatically disposed, which can lead to memory leaks or bugs.
    CounterCubit counter = CounterCubit();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      drawer: Drawer(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap:
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MyHomePage(title: ''),
                      ),
                    ),
                child: Text(
                  'Home page 1',
                  style: TextStyle(color: Colors.black, fontSize: 20),
                ),
              ),
              SizedBox(height: 10),
              GestureDetector(
                onTap:
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MyHomePage(title: ''),
                      ),
                    ),
                child: Text(
                  'Home page 2',
                  style: TextStyle(color: Colors.black, fontSize: 20),
                ),
              ),
            ],
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            BlocBuilder(
              bloc: countercubit,
              builder: (context, state) {
                return Text('$state');
              },
            ),
          ],
        ),
      ),

      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            //         CounterCubit().increament is a reference to the increament() method of a CounterCubit instance, but the method itself is not invoked immediately.

            // This way, when the button is pressed, the increament() method will be called using the instance of CounterCubit that is provided by the BlocProvider (if you're using BlocProvider to provide the CounterCubit).
            onPressed: () {
              countercubit.increament();

              // if i didn't use setstate i will not notify to the counter . the value has been changed
              // when i use setstate rebuild will happens
            },
            tooltip: 'Increment',
            child: const Icon(Icons.add),
          ), // This trailing comma makes auto-formatting nicer for build methods.

          SizedBox(width: 10),

          FloatingActionButton(
            onPressed: () {
              countercubit.decreament();
            },
            tooltip: 'Decreament',
            child: const Icon(Icons.minimize),
          ),
        ],
      ),
    );
  }
}
