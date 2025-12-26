import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Loginscreen extends StatelessWidget {
  const Loginscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Iniciar sesión")),

      body: formularioLogin(context),
    );
  }
}

Widget formularioLogin(context) {
  TextEditingController correo = TextEditingController();

  TextEditingController contrasenia = TextEditingController();

  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Column(
      children: [
        Text(
          "Iniciar sesión",
          style: TextStyle(fontSize: 30),
          textAlign: TextAlign.center,
        ),
        Text(""),
        Text("Debe Llenar todos los campos solicitados"),

        TextField(
          controller: correo,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            labelText: "Ingrese un correo eletrónico",
          ),
        ),
        Text(""),

        TextField(
          controller: contrasenia,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            labelText: "Ingrese una contraseña",
          ),
        ),
        Text(""),

        ElevatedButton(
          onPressed: () => iniciarFire(correo, contrasenia, context),
          child: Text("Iniciar sesión"),
        ),
      ],
    ),
  );
}

Future<void> iniciarFire(email, password, context) async {
  if (email.text.isEmpty || password.text.isEmpty) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Error"),
          content: Text("Debe llenar todos los campos"),

          actions: [
            TextButton(
              onPressed: Navigator.of(context).pop,
              child: Text("Cerrar"),
            ),
          ],
        );
      },
    );
    return;
  }

  try {

    final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email.text,
      password: password.text,
    );

    Navigator.pushNamed(context, "/comentarios");


  } on FirebaseAuthException catch (e) {
    print("El error de login es: ${e.code}");

    String mensaje = "";

    switch (e.code) {
      case "auth/user-not-found":
        mensaje = "No existe uan cuenta con este correo";
        break;
      case 'wrong-password':
        mensaje = 'Contraseña incorrecta.';
        break;
      case 'invalid-email':
        mensaje = 'Formato de correo electrónico inválido.';
        break;
      case 'invalid-credential':
        mensaje = "Credenciales inválidas";
        break;
      default:
        mensaje = "Error desconocido";
    }

    showDialog(context: context, builder: (context){
      return AlertDialog(
        title: Text("Error"),
        content: Text(mensaje),

        actions: [
          TextButton(onPressed: Navigator.of(context).pop, child: Text("Cerrar"))
        ],

      );
    });


  }
}
