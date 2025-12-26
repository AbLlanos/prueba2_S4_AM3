import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:prueba_2_s4_am3/screens/comentariosScreen.dart';
import 'package:prueba_2_s4_am3/screens/listaSeriesScreen.dart';
import 'package:prueba_2_s4_am3/screens/loginScreen.dart';
import 'package:prueba_2_s4_am3/screens/registroScreen.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const Prueba2());
}

class Prueba2 extends StatelessWidget {
  const Prueba2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/login': (context) => Loginscreen(),
        '/registro': (context) => Registroscreen(),
        '/comentarios': (context) => Comentariosscreen(),
        '/listaSeries': (context) => listaSeriesScreen(),
      },

      home: Cuerpo(),
    );
  }
}

class Cuerpo extends StatelessWidget {
  const Cuerpo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(title: Text("Pantalla Principal")),

      body: Center(
        child: Column(
          children: [
        
            //Text("Prueba 2", style: TextStyle(fontSize: 30),textAlign: TextAlign.center),
            Text(""),
        
            Text("Desarrollado por: Abner Salazar", style: TextStyle(fontSize: 20),textAlign: TextAlign.center),
            Text(""),
        
            Text("Usuario de GitHub: AbLlanos", style: TextStyle(fontSize: 20),textAlign: TextAlign.center),
            Text(""),
        
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, "/login"),
              child: Text("Iniciar sesión"),
            ),
            Text(""),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, "/registro"),
              child: Text("Registrarse"),
            ),
          ],
        ),
      ),
    );
  }
}
