import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() => runApp(BankApp());

class BankApp extends StatefulWidget {
  const BankApp({super.key});

  @override
  _BankAppState createState() => _BankAppState();
}

class _BankAppState extends State<BankApp> {
  String customerName = '';
  double balance = 0.0;

  Future<void> fetchCustomer(String id) async {
    final url =
        'http://192.168.29.64:3000/api/customer/$id'; // Replace with your IP
    final response = await http.get(Uri.parse(url));
    print(response.body);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        customerName = data['customer']['name'];
        balance = data['customer']['balance'];
      });
    } else {
      print("Failed to fetch data");
    }
  }

  @override
  void initState() {
    super.initState();
    fetchCustomer("CUST1001");
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Finacle API Simulation")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Customer: $customerName"),
              Text("Balance: ₹$balance"),
            ],
          ),
        ),
      ),
    );
  }
}
