import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_2/bloc/authbloc.dart';
import 'package:flutter_application_2/bloc/authevent.dart';
import 'package:flutter_application_2/bloc/authstate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final TextEditingController _usernamecontroller = TextEditingController();
  final TextEditingController _passwordcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    var authstate = BlocProvider.of<Authbloc>(context);
    return MaterialApp(
      home: Scaffold(
        body: BlocListener<Authbloc, Authstate>(
          bloc: authstate,
          listener: (context, state) {
            if (state is AuthLogInSucess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.sucessmessage ?? '')),
              );
            } else if (state is AuthLogInFailure) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text("failure")));
            }
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Usernname',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              TextField(controller: _usernamecontroller),
              SizedBox(height: 20),
              Text(
                'Password',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              TextField(controller: _passwordcontroller),
              ElevatedButton(
                onPressed: () {
                  authstate.add(
                    AuthLogInRequested(
                      username: _usernamecontroller.text,
                      password: _passwordcontroller.text,
                    ),
                  );
                },
                child: Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
