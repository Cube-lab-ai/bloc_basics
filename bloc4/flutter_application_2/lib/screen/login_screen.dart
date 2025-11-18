import 'package:flutter/material.dart';
import 'package:flutter_application_2/bloc/authbloc.dart';
import 'package:flutter_application_2/bloc/authevent.dart';
import 'package:flutter_application_2/bloc/authstate.dart';
import 'package:flutter_application_2/screen/home_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();
  @override
  Widget build(BuildContext context) {
    var authbloc = context.read<Authbloc>();
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(8),
        child: BlocListener<Authbloc, Authstate>(
          listener: (context, state) {
            if (state is AuthSucessState) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
              );
            } else if (state is AuthFailureState) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Enter UserName'),
              TextField(
                controller: username,
                decoration: InputDecoration(border: OutlineInputBorder()),
              ),
              SizedBox(height: 20),
              Text('Enter Password'),
              TextField(
                controller: password,
                decoration: InputDecoration(border: OutlineInputBorder()),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  authbloc.add(
                    AuthLoginRequested(
                      username: username.text,
                      passowrd: password.text,
                    ),
                  );
                },
                child: Text('LogIn'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
