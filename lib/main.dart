import 'package:flutter/material.dart';

void main() {
  runApp(const myapp());
}

class myapp extends StatelessWidget {
  const myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'viaje',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const myhomepage(title: 'costo y tiempo de viaje'),
    );
  }
}

class myhomepage extends StatefulWidget {
  const myhomepage({super.key, required this.title});

  final String title;

  @override
  State<myhomepage> createState() => _myhomepageState();
}

class _myhomepageState extends State<myhomepage> {
  final distanciaController = TextEditingController();
  final precioController = TextEditingController();
  final consumoController = TextEditingController();
  final velocidadController = TextEditingController();

  String costo = '';
  String tiempo = '';

  void calcular() {
    double distancia = double.tryParse(distanciaController.text) ?? 0;
    double precio = double.tryParse(precioController.text) ?? 0;
    double consumo = double.tryParse(consumoController.text) ?? 0;
    double velocidad = double.tryParse(velocidadController.text) ?? 0;

    double resultadoCosto = 0;
    double resultadoTiempo = 0;

    if (consumo > 0) {
      resultadoCosto = (distancia / consumo) * precio;
    }

    if (velocidad > 0) {
      resultadoTiempo = distancia / velocidad;
    }

    setState(() {
      costo = resultadoCosto.toStringAsFixed(2);
      tiempo = resultadoTiempo.toStringAsFixed(2);
    });
  }

  Widget campo(String texto, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: texto,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            campo('distancia (km)', distanciaController),
            campo('precio combustible (uyu\$/1)', precioController),
            campo('consumo (km/l)', consumoController),
            campo('velocidad media (km/h)', velocidadController),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: calcular,
              child: const Text('calcular'),
            ),
            const SizedBox(height: 20),
            Text('costo estimado: uyu\$ $costo'),
            Text('tiempo estimado: $tiempo h'),
          ],
        ),
      ),
    );
  }
}