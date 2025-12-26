import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class Comentariosscreen extends StatelessWidget {
  const Comentariosscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Comentario")),

      drawer: Drawer(
        child: ListView(
          children: [
            ListTile(
              title: Text("ir a Comentarios"),

              onTap: () {
                Navigator.pushNamed(context, "/comentarios");
              },
            ),

            ListTile(
              title: Text("ir a lista"),

              onTap: () {
                Navigator.pushNamed(context, '/listaSeries');
              },
            ),
          ],
        ),
      ),

      body: formularioComentario(context),
    );
  }
}

Widget formularioComentario(context) {
  TextEditingController idcomentario = TextEditingController();

  TextEditingController serie = TextEditingController();

  TextEditingController comentario = TextEditingController();

  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Column(
      children: [
        Text(
          "Realizar Comentario",
          style: TextStyle(fontSize: 30),
          textAlign: TextAlign.center,
        ),
        Text(""),
        Text("Debe Llenar todos los espacios"),

        TextField(
          controller: idcomentario,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            labelText: "Ingrese el id del comentario",
          ),
        ),
        Text(""),

        TextField(
          controller: serie,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            labelText: "Ingrese el nombre de la serie",
          ),
        ),
        Text(""),

        TextField(
          controller: comentario,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            labelText: "Ingrese un comentario",
          ),
        ),
        Text(""),

        ElevatedButton(
          onPressed: () =>
              guardarComentaio(idcomentario, serie, comentario, context),
          child: Text("Guardar comentario"),
        ),
      ],
    ),
  );
}

Future<void> guardarComentaio(id, serie, comentario, context) async {
  DatabaseReference ref = FirebaseDatabase.instance.ref(
    "comentarios/${id.text}",
  );

  await ref.set({"serie": serie.text, "comentario": comentario.text});

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text("Listo"),
        content: Text("Comentario guardado"),

        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text("OK"),
          ),
        ],
      );
    },
  );
}
