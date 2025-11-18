import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:io';
import 'package:googleapis_auth/auth_io.dart';

Future<String> getAccessToken() async {
  final accountCredentials = ServiceAccountCredentials.fromJson(
    File('assets/service-account.json').readAsStringSync(),
  );

  final scopes = ['https://www.googleapis.com/auth/cloud-platform'];

  final client = await clientViaServiceAccount(accountCredentials, scopes);
  final accessToken = client.credentials.accessToken.data;

  client.close();

  return accessToken;
}

Future<String> generateText(String prompt) async {
  final accessToken = await getAccessToken();

  final url = Uri.parse(
    'https://us-central1-aiplatform.googleapis.com/v1/projects/neural-medium-466806-u5/locations/us-central1/publishers/google/models/gemini-pro:predict',
  );

  final headers = {
    'Authorization': 'Bearer $accessToken',
    'Content-Type': 'application/json',
  };

  final body = jsonEncode({
    "instances": [
      {"prompt": prompt},
    ],
    "parameters": {
      "temperature": 0.7,
      "maxOutputTokens": 256,
      "topP": 1,
      "topK": 40,
    },
  });

  final response = await http.post(url, headers: headers, body: body);

  if (response.statusCode == 200) {
    final result = jsonDecode(response.body);
    return result['predictions'][0]['content'];
  } else {
    throw Exception('Error: ${response.statusCode} ${response.body}');
  }
}

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: GeminiChatPage());
  }
}

class GeminiChatPage extends StatefulWidget {
  const GeminiChatPage({Key? key}) : super(key: key);

  @override
  State<GeminiChatPage> createState() => _GeminiChatPageState();
}

class _GeminiChatPageState extends State<GeminiChatPage> {
  String output = "Ask me something!"; // ✅ Declare the `output` variable

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Gemini Chat")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(output), // ✅ Display the response here
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final result = await generateText("What is Flutter?");
                setState(() {
                  output = result;
                });
              },
              child: Text("Ask Gemini"),
            ),
          ],
        ),
      ),
    );
  }
}
