import 'dart:convert';

import 'package:flutter/material.dart';

class listaSeriesScreen extends StatelessWidget {
  const listaSeriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lista de series")),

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

      body: ListarSeries(context),
    );
  }
}

//Leer un lsita
Future<List<dynamic>> LeerListaFire(context) async {
  final data = await DefaultAssetBundle.of(
    context,
  ).loadString("assets/data/series.json");

  return json.decode(data)["series"];
}

//Crear lista
Widget ListarSeries(context) {
  return FutureBuilder(
    future: LeerListaFire(context),
    builder: (context, snapshot) {
      if (snapshot.hasData) {
        final data = snapshot.data!;
        return ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final item = data[index];

            return ListTile(
              onTap: () => mostrarInfo(context, item),

              title: Text(item['titulo']),
              subtitle: Column(
                children: [
                  Text(item['descripcion']),

                  Image.network(
                    item['info']['imagen'],
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,

                    errorBuilder: (context, error, stackTrace) =>
                        Icon(Icons.movie, size: 40),
                  ),
                ],
              ),
            );
          },
        );
      } else {
        return Text("No hya datos disponibles delas series");
      }
    },
  );
}

void mostrarInfo(context, item) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(item['titulo']),

      content: Column(
        children: [
          Text('Año: ${item['anio']}'),
          Text('Descripción: ${item['descripcion']}'),
          Text(""),
          ClipRRect(
            child: Image.network(
              item['info']['imagen'],
              width: 200,
              height: 300,
              fit: BoxFit.cover,

              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.movie, size: 60),
            ),
          ),
          Text(""),
          Text('Temporadas: ${item['metadata']['temporadas']}'),
          Text('Creador: ${item['metadata']['creador']}'),
          Text('URL: ${item['info']['url']}'),
        ],
      ),

      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Cerrar'),
        ),
      ],
    ),
  );
}
