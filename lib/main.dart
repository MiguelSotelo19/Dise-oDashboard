import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Mi App'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 1. Un Row para el encabezado (logo + nombre de app + ícono).
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.apps, size: 40, color: Colors.blue),
                Text('Mi Aplicación', style: TextStyle(fontSize: 20)),
                Icon(Icons.menu, size: 40, color: Colors.grey),
              ],
            ),
            
            SizedBox(height: 20),
            
            // 2. Un Row con tres contenedores coloridos (tarjetas).
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 100,
                    color: Colors.red,
                    child: Center(child: Text('Tarjeta 1')),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Container(
                    height: 100,
                    color: Colors.green,
                    child: Center(child: Text('Tarjeta 2')),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Container(
                    height: 100,
                    color: Colors.blue,
                    child: Center(child: Text('Tarjeta 3')),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 20),
            
            // 3. Una Column con dos contenedores grandes (secciones de datos).
            Container(
              height: 150,
              width: double.infinity,
              color: Colors.orange,
              child: Center(child: Text('Sección 1', style: TextStyle(fontSize: 18))),
            ),
            
            SizedBox(height: 10),
            
            Container(
              height: 150,
              width: double.infinity,
              color: Colors.purple,
              child: Center(child: Text('Sección 2', style: TextStyle(fontSize: 18))),
            ),
          ],
        ),
      ),
    );
  }
}