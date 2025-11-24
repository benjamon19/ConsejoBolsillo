import 'package:flutter/material.dart';
// 1. Importamos el paquete para hacer peticiones web
import 'package:http/http.dart' as http;
// 2. Importamos esto para entender el formato JSON que manda Django
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi Primera App Fullstack',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const PantallaPrincipal(),
    );
  }
}

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});
  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  // Variable para mostrar el texto en pantalla
  String mensajeEnPantalla = "Esperando a Django...";

  // --- FUNCIÓN CLAVE: CONECTAR CON EL SERVIDOR ---
  Future<void> pedirSaludoAlServidor() async {
    // IMPORTANTE: Para el emulador, tu PC no es "localhost", es "10.0.2.2"
    final url = Uri.parse('http://10.0.2.2:8000/api/saludo/');

    setState(() {
      mensajeEnPantalla = "Conectando...";
    });

    try {
      // Hacemos la petición GET
      final respuesta = await http.get(url);

      if (respuesta.statusCode == 200) {
        // Si todo salió bien (código 200)
        // Decodificamos el JSON que llegó
        final datosDecodificados = jsonDecode(respuesta.body);

        // Actualizamos la pantalla con el mensaje que vino del servidor
        setState(() {
          mensajeEnPantalla = datosDecodificados['mensaje'];
        });
      } else {
        setState(() {
          mensajeEnPantalla = "Error del servidor: ${respuesta.statusCode}";
        });
      }
    } catch (e) {
      // Si hubo un error de red (ej. servidor apagado)
      setState(() {
        mensajeEnPantalla = "No se pudo conectar. ¿Está prendido Django?";
      });
      debugPrint("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Conexión Flutter <-> Django'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Text(
            mensajeEnPantalla,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: pedirSaludoAlServidor, // <-- Al pulsar, llama a la función
        label: const Text('¡Saludar!'),
        icon: const Icon(Icons.send),
      ),
    );
  }
}