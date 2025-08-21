import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'api_service.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'English Tutor',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _serverStatus = 'Checking...';
  String _echoResponse = 'Press button to test';
  final _textController = TextEditingController();

  // Проверка соединения при запуске
  @override
  void initState() {
    super.initState();
    _checkServer();
  }

  Future<void> _checkServer() async {
    try {
      final response = await ApiService.healthCheck();
      setState(() {
        _serverStatus = '✅ Server is working!\n${response['message']}';
      });
    } catch (e) {
      setState(() {
        _serverStatus = '❌ Error: $e';
      });
    }
  }

  Future<void> _sendEcho() async {
    if (_textController.text.isEmpty) return;
    
    setState(() {
      _echoResponse = 'Sending...';
    });

    try {
      final response = await ApiService.sendEcho(_textController.text);
      setState(() {
        _echoResponse = '✅ Response: ${response['echo']['text']}\n'
                       'Timestamp: ${response['timestamp']}';
      });
    } catch (e) {
      setState(() {
        _echoResponse = '❌ Error: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('English Tutor - API Test'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Статус сервера
            Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text('Server Status', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text(_serverStatus, textAlign: TextAlign.center),
                  ],
                ),
              ),
            ),
            
            SizedBox(height: 20),
            
            // Поле ввода и кнопка
            TextField(
              controller: _textController,
              decoration: InputDecoration(
                labelText: 'Message to send',
                border: OutlineInputBorder(),
                hintText: 'Enter your message...',
              ),
            ),
            
            SizedBox(height: 16),
            
            ElevatedButton(
              onPressed: _sendEcho,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text('Send Echo Request', style: TextStyle(fontSize: 16)),
            ),
            
            SizedBox(height: 20),
            
            // Ответ от сервера
            Card(
              color: Colors.grey[100],
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text('Server Response', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text(_echoResponse, textAlign: TextAlign.center),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      
      // Кнопка обновления внизу
      floatingActionButton: FloatingActionButton(
        onPressed: _checkServer,
        child: Icon(Icons.refresh),
        backgroundColor: Colors.blue,
      ),
    );
  }
}