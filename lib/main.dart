// ============================================================================
// Proyecto: Plantas App
// Autor:    José David Castillo
// Matrícula: 2024-1546
// Descripción: Aplicación CRUD para gestionar especies de plantas usando
//              SQLite como base de datos local.
// ============================================================================

import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Plantas App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const PlantasPage(),
    );
  }
}

class DatabaseHelper {
  static Database? _db;

  static Future<Database> getDatabase() async {
    if (_db != null) return _db!;
    final path = join(await getDatabasesPath(), 'plantas.db');
    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE plantas(id INTEGER PRIMARY KEY AUTOINCREMENT, nombre TEXT)',
        );
      },
    );
    return _db!;
  }

  static Future<void> insertar(String nombre) async {
    final db = await getDatabase();
    await db.insert('plantas', {'nombre': nombre});
  }

  static Future<List<Map<String, dynamic>>> obtenerTodas() async {
    final db = await getDatabase();
    return await db.query('plantas');
  }

  static Future<void> eliminar(int id) async {
    final db = await getDatabase();
    await db.delete('plantas', where: 'id = ?', whereArgs: [id]);
  }
}

class PlantasPage extends StatefulWidget {
  const PlantasPage({super.key});

  @override
  State<PlantasPage> createState() => _PlantasPageState();
}

class _PlantasPageState extends State<PlantasPage> {
  final TextEditingController _controller = TextEditingController();
  List<Map<String, dynamic>> _plantas = [];

  @override
  void initState() {
    super.initState();
    _cargarPlantas();
  }

  Future<void> _cargarPlantas() async {
    final lista = await DatabaseHelper.obtenerTodas();
    setState(() {
      _plantas = lista;
    });
  }

  Future<void> _agregarPlanta() async {
    final nombre = _controller.text.trim();
    if (nombre.isEmpty) return;
    await DatabaseHelper.insertar(nombre);
    _controller.clear();
    await _cargarPlantas();
  }

  Future<void> _eliminarPlanta(int id) async {
    await DatabaseHelper.eliminar(id);
    await _cargarPlantas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Especies de Plantas'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'Nombre de la especie',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _agregarPlanta,
                  child: const Text('Guardar'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _plantas.isEmpty
                  ? const Center(
                      child: Text('No hay especies guardadas aún.'),
                    )
                  : ListView.builder(
                      itemCount: _plantas.length,
                      itemBuilder: (context, index) {
                        final planta = _plantas[index];
                        return ListTile(
                          leading: const Icon(Icons.eco, color: Colors.green),
                          title: Text(planta['nombre']),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _eliminarPlanta(planta['id']),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
