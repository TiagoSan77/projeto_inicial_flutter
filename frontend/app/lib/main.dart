import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String resultado = 'Clique aqui para buscar dados';
  Future<void> buscarDados() async {
    final url = Uri.parse('https://jsonplaceholder.typicode.com/todos/1');
    try {
      final response = await http.get(url);
      setState(() {
        resultado = response.body;
      });
    } catch (e) {
      setState(() {
        resultado = 'Erro';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xff00BCD1),
        title: Text('MEU_APP', style: TextStyle(color: Colors.white)),
      ),

      body: Center(
        child: Column(
          spacing: 20,
          mainAxisAlignment: MainAxisAlignment.center,
          children: ([
            ElevatedButton(onPressed: buscarDados, child: Text('Buscar')),

            Text(resultado),

            Row(
              spacing: 20,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Text('ola'),Text('ola')],)
          ]),
        ),
      ),
    );
  }
}
