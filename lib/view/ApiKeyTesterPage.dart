import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiKeyTesterPage extends StatefulWidget {
  const ApiKeyTesterPage({super.key});

  @override
  State<ApiKeyTesterPage> createState() => _ApiKeyTesterPageState();
}

class _ApiKeyTesterPageState extends State<ApiKeyTesterPage> {
  final TextEditingController keyController = TextEditingController();
  String result = "";
  bool isLoading = false;

  Future<void> testApiKey() async {
    final apiKey = keyController.text.trim();
    if (apiKey.isEmpty) {
      setState(() {
        result = "⚠️ Please enter an API key.";
      });
      return;
    }

    setState(() {
      isLoading = true;
      result = "";
    });

    try {
      final response = await http.post(
        Uri.parse("https://api.openai.com/v1/chat/completions"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $apiKey",
        },
        body: jsonEncode({
          "model": "gpt-3.5-turbo",
          "messages": [
            {"role": "system", "content": "You are testing API key."},
            {"role": "user", "content": "Say hello!"}
          ],
          "max_tokens": 20,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          result = "✅ API Key is valid!\nReply: ${data['choices'][0]['message']['content']}";
        });
      } else if (response.statusCode == 401) {
        setState(() {
          result = "❌ Invalid API Key!";
        });
      } else if (response.statusCode == 429) {
        setState(() {
          result = "⚠️ Too many requests. Key might be rate-limited.";
        });
      } else {
        setState(() {
          result = "❌ Error ${response.statusCode}: ${response.body}";
        });
      }
    } catch (e) {
      setState(() {
        result = "❌ Exception: $e";
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Test OpenAI API Key")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: keyController,
              decoration: const InputDecoration(
                labelText: "Enter API Key",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: isLoading ? null : testApiKey,
              child: isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text("Test Key"),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  result,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
