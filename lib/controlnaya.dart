import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _inputText = '';
  String _memoryText = '128GB';

  void _updateMemory() {
    final text = _inputText.trim();
    if (text.isEmpty) {
      return;
    }
    setState(() {
      _memoryText = text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Поиск',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Container(height: 4),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Введите чтото хоятб, Кот',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ),
                  Container(height: 8),
                  Container(
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        IconButton(onPressed: () {}, icon: Icon(Icons.search)),
                        Expanded(
                          child: TextField(
                            onChanged: (value) {
                              _inputText = value;
                            },
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: 'Например: Пулемёт',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(height: 10),
                  InkWell(
                    onTap: _updateMemory,
                    child: Container(
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'Добавить в список',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(height: 1, color: Colors.blue.shade200),
            _memoryCard(_memoryText),
            _memoryCard(_memoryText),
            Container(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _memoryCard(String memoryText) {
    return Container(
      margin: EdgeInsets.fromLTRB(12, 12, 12, 0),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            Container(
              width: 70,
              height: 90,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Image.network(
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ8GY3wofBj6KyIGXNtkrDjfgmP8UOrMgJhiw&s',
              fit: BoxFit.cover,
            ),
          ),
          Container(width: 12),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    memoryText,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
