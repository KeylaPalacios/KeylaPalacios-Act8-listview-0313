import 'package:flutter/material.dart';

void main() => runApp(const AppMaquillaje());

class AppMaquillaje extends StatelessWidget {
  const AppMaquillaje({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tienda de Maquillaje Keyla Palacios',
      theme: ThemeData(
        primaryColor: Colors.pink.shade300,
        hintColor: Colors.pink.shade100,
        scaffoldBackgroundColor: Colors.pink.shade50,
      ),
      home: const PaginaPrincipalMaquillaje(),
    );
  }
}

class PaginaPrincipalMaquillaje extends StatelessWidget {
  const PaginaPrincipalMaquillaje({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tienda de Maquillaje Keyla Palacios',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.pink.shade300,
        elevation: 10,
        shadowColor: Colors.pink.shade100,
        leading: const Icon(Icons.brush, color: Colors.white, size: 30),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined, color: Colors.white, size: 28),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.white, size: 28),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        itemCount: 4,
        itemBuilder: (context, index) {
          final List<Map<String, dynamic>> items = [
            {
              't': 'Base de Maquillaje',
              's': 'Cobertura perfecta para un acabado natural.',
              'i': Icons.face_retouching_natural,
              'c': Colors.red.shade200,
            },
            {
              't': 'Paleta de Sombras',
              's': 'Colores vibrantes para una mirada de impacto.',
              'i': Icons.palette,
              'c': Colors.purple.shade200,
            },
            {
              't': 'Labial Líquido Mate',
              's': 'Larga duración con un color intenso y sin transferencias.',
              'i': Icons.brush,
              'c': Colors.orange.shade200,
            },
            {
              't': 'Máscara de Pestañas',
              's': 'Volumen y definición para una mirada dramática.',
              'i': Icons.visibility,
              'c': Colors.blue.shade200,
            },
          ];

          final item = items[index];

          return Card(
            elevation: 8,
            shadowColor: Colors.pink.withAlpha(77),
            margin: const EdgeInsets.only(bottom: 25),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () {
                debugPrint('Ver producto: ${item['t']}');
              },
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 35,
                      backgroundColor: (item['c'] as Color).withAlpha(50),
                      child: Icon(
                        item['i'] as IconData,
                        color: item['c'] as Color? ?? Colors.pink,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['t'] as String,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            item['s'] as String,
                            style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios, color: Colors.pink, size: 20),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
