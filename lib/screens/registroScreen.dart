import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Registroscreen extends StatelessWidget {
  const Registroscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Registro")),

      body: formularioRegistro(context),
    );
  }
}

Widget formularioRegistro(context) {
  TextEditingController correo = TextEditingController();

  TextEditingController contrasenia = TextEditingController();

  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Column(
      children: [
        Text(
          "Registro",
          style: TextStyle(fontSize: 30),
          textAlign: TextAlign.center,
        ),
        Text(""),
        Text("Debe Llenar todos lso espacios"),

        TextField(
          controller: correo,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            labelText: "Ingrese un correo eletronico",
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
          onPressed: () => RegistroFire(correo, contrasenia, context),
          child: Text("Registrarse"),
        ),
      ],
    ),
  );
}

Future<void> RegistroFire(correo, contrasenia, context) async {
  if (correo.text.isEmpty || contrasenia.text.isEmpty) {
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
    final credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(
          email: correo.text,
          password: contrasenia.text,
        );

    Navigator.pushNamed(context, "/login");
  } on FirebaseAuthException catch (e) {
    print("El error de registro es: ${e.code}");

    String mensaje = "";

    switch (e.code) {
      case "weak-password":
        mensaje = "la contraseña es debil";
        break;
      case "email-already-in-use":
        mensaje = "Correo ya en uso";
        break;
      case "invalid-email":
        mensaje = "Formaro de Correo electrónico inválido";
        break;
      default:
        mensaje = "Error desconocido";
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Error"),
          content: Text(mensaje),

          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  } catch (e) {
    print(e);
  }
}
