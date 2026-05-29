import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: Scaffold(body: CounterApp())));
}

class CounterApp extends StatefulWidget {
  CounterApp({super.key});
  @override
  _CounterAppState createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  int _counter = 0;
  int _lastCounter = 0;

  // Увеличение на 1
  void _plus() {
    setState(() {
      if (_counter < 10) {
        _lastCounter = _counter;
        _counter++;
      }
    });
  }

  // Уменьшение на 1
  void _minus() {
    setState(() {
      if (_counter > -10) {
        _lastCounter = _counter;
        _counter--;
      }
    });
  }

  // Сброс
  void _zero() {
    setState(() {
      _lastCounter = _counter;
      _counter = 0;
    });
  }

  // Цвет текста
  Color _getCounterColor() {
    if (_counter > 0) {
      return Colors.green;
    } else if (_counter < 0) {
      return Colors.red;
    } else {
      return Colors.blue;
    }
  }

  // Сообщение
  String _getMessage() {
    if (_counter > 0) {
      return 'Число положительное';
    } else if (_counter < 0) {
      return 'Число отрицательное';
    } else {
      return 'Ноль';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Значение счетчика:',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        Text(
          '$_counter',
          style: TextStyle(fontSize: 22, color: _getCounterColor()),
        ),
        Text(_getMessage(), style: TextStyle(fontSize: 18)),
        Text(
          'Предыдущее значение: $_lastCounter',
          style: TextStyle(fontSize: 18),
        ),
        // Кнопки
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: Text('Увеличить +1', style: TextStyle(fontSize: 22)),
              onPressed: _plus,
            ),
            ElevatedButton(
              child: Text('Уменьшить -1', style: TextStyle(fontSize: 22)),
              onPressed: _minus,
            ),
            ElevatedButton(
              child: Text('Сброс 0', style: TextStyle(fontSize: 22)),
              onPressed: _zero,
            ),
          ],
        ),
      ],
    );
  }
}
