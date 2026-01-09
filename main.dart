import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:math';

void main() {
  runApp(const BabyStepsApp());
}

class BabyStepsApp extends StatelessWidget {
  const BabyStepsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BabySteps',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.pink.shade200,
      ),
      home: const HomeScreen(),
    );
  }
}

class Registro {
  final String tipo;
  final String nota;
  final DateTime fecha;
  Registro({required this.tipo, required this.nota, required this.fecha});
}

class Consejo {
  final String mes;
  final String titulo;
  final String descripcion;
  final IconData icono;
  Consejo({required this.mes, required this.titulo, required this.descripcion, required this.icono});
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Registro> _registros = [];
  String _nombreBebe = "tu peque"; // Nombre por defecto
  
  // TUS CONSEJOS ORIGINALES COMPLETOS
  final List<Consejo> _guiaConsejos = [
    Consejo(mes: "1-2", titulo: "Contacto y reflejos", descripcion: "Contacto piel con piel, reflejos del bebe como el agarre y el de busqueda, empieza a levantar la cabeza.", icono: Icons.child_care),
    Consejo(mes: "2-3", titulo: "Rutina del sueño, sonrisa social", descripcion: "Tener rutina del sueño, Comienza a sonreír a las personas y a seguir objetos con la mirada.", icono: Icons.sentiment_very_satisfied),
    Consejo(mes: "4", titulo: "Agarra objetos", descripcion: "Empieza a usar las manos y los ojos a la vez para alcanzar juguetes.", icono: Icons.front_hand),
    Consejo(mes: "5-6", titulo: "Se mantiene sentado", descripcion: "Reconoce caras familiares y se mantiene sentado con apoyo.", icono: Icons.accessibility_new),
    Consejo(mes: "7-8", titulo: "Empieza el gateo", descripcion: "Se arrastra o gatea para explorar su entorno.", icono: Icons.directions_run),
    Consejo(mes: "9", titulo: "Se pone de pie", descripcion: "Se apoya en muebles para levantarse por sí solo.", icono: Icons.home),
    Consejo(mes: "10-12", titulo: "Pinza con los dedos", descripcion: "Empieza a recoger objetos pequeños con el pulgar e el índice.", icono: Icons.touch_app),
    Consejo(mes: "12", titulo: "Primeros pasos", descripcion: "Da sus primeros pasos con ayuda o solo. ¡Un hito clave!", icono: Icons.straighten),
    Consejo(mes: "13-14", titulo: "Primeras palabras", descripcion: "Dice 'mamaa', 'papaa' o palabras sencillas con sentido, como AGUAA.", icono: Icons.record_voice_over),
    Consejo(mes: "15", titulo: "Usa la cuchara", descripcion: "Intenta comer solo, aunque todavía se manche entero.", icono: Icons.restaurant),
    Consejo(mes: "16", titulo: "Sube escalones", descripcion: "Puede subir escalones gateando o de la mano.", icono: Icons.stairs),
    Consejo(mes: "18", titulo: "Autonomía", descripcion: "Bebe de una taza solo y ayuda a vestirse. ¡Ya es un MáquinA!", icono: Icons.emoji_events),
  ];

  // TUS FRASES PERSONALIZADAS
  final List<String> _frasesBase = [
    "Lo estás haciendo genial con, Papitoll.",
    "Pasito a pasito, DESPASITOO,.. como",
    "Tranqui, en cuanto duerma el peque, a dormir también",
    "Este momento es único, disfrutalo con",
    "Hacemos LO MEJOR Papa, para el MEJOR.",
  ];
  
  late String _fraseDelDia;

  @override
  void initState() {
    super.initState();
    _actualizarFrase();
  }

  void _actualizarFrase() {
    int index = Random().nextInt(_frasesBase.length);
    String base = _frasesBase[index];
    setState(() {
      // Si la frase es la de "LO MEJOR", no le añadimos el nombre al final para que no quede raro, o sí, según prefieras
      if (index == 4 || index == 0 || index == 2) {
         _fraseDelDia = base; 
      } else {
         _fraseDelDia = "$base $_nombreBebe";
      }
    });
  }

  // VENTANA PARA CAMBIAR EL NOMBRE
  void _cambiarNombre() {
    TextEditingController _nameController = TextEditingController(text: _nombreBebe);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Nombre del bebé"),
        content: TextField(
          controller: _nameController,
          decoration: const InputDecoration(hintText: "Escribe su nombre aquí"),
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _nombreBebe = _nameController.text.isEmpty ? "tu peque" : _nameController.text;
                _actualizarFrase();
              });
              Navigator.pop(context);
            },
            child: const Text("Guardar"),
          )
        ],
      ),
    );
  }

  void _agregarRegistro(String tipo, String nota) {
    setState(() {
      _registros.insert(0, Registro(tipo: tipo, nota: nota, fecha: DateTime.now()));
    });
  }

  void _mostrarFormulario() {
    String seleccion = 'Toma';
    TextEditingController notaController = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, top: 20, left: 25, right: 25),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("¿Qué ha pasado hoy?", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            DropdownButtonFormField<String>(
              value: seleccion,
              decoration: const InputDecoration(border: OutlineInputBorder(), labelText: "Actividad"),
              items: ['Toma', 'Sueño', 'Pañal', 'Medicina'].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
              onChanged: (val) => seleccion = val!,
            ),
            const SizedBox(height: 15),
            TextField(controller: notaController, decoration: const InputDecoration(labelText: "Notas", border: OutlineInputBorder())),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () { _agregarRegistro(seleccion, notaController.text); Navigator.pop(context); },
                child: const Text("Guardar Registro"),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text("BabySteps 👶"),
          actions: [
            IconButton(icon: const Icon(Icons.settings), onPressed: _cambiarNombre),
          ],
          bottom: const TabBar(tabs: [Tab(text: "Consejos"), Tab(text: "Diario")]),
        ),
        body: Column(
          children: [
            // Banner con TUS frases
            Container(
              padding: const EdgeInsets.all(15), margin: const EdgeInsets.all(15),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)]),
              child: Row(
                children: [
                  CircleAvatar(backgroundColor: Colors.pink.shade50, child: const Icon(Icons.favorite, color: Colors.pink)),
                  const SizedBox(width: 15),
                  Expanded(child: Text(_fraseDelDia, style: const TextStyle(fontStyle: FontStyle.italic))),
                ],
              ),
            ),
            Expanded(child: TabBarView(children: [_buildListaConsejos(), _buildListaDiario()])),
          ],
        ),
        floatingActionButton: FloatingActionButton(onPressed: _mostrarFormulario, child: const Icon(Icons.add)),
      ),
    );
  }

  Widget _buildListaConsejos() {
    return ListView.builder(
      itemCount: _guiaConsejos.length,
      itemBuilder: (context, index) {
        final c = _guiaConsejos[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: CircleAvatar(
              radius: 25, 
              backgroundColor: Colors.blue.shade50, 
              child: Text(c.mes, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))
            ),
            title: Text(c.titulo, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(c.descripcion),
          ),
        );
      },
    );
  }

  Widget _buildListaDiario() {
    if (_registros.isEmpty) return const Center(child: Text("Sin registros hoy. ¡Pulsa el +!"));
    return ListView.builder(
      itemCount: _registros.length,
      itemBuilder: (context, index) {
        final r = _registros[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          child: ListTile(
            leading: const Icon(Icons.check_circle, color: Colors.green),
            title: Text("${r.tipo} - ${DateFormat('HH:mm').format(r.fecha)}"),
            subtitle: Text(r.nota),
          ),
        );
      },
    );
  }
}