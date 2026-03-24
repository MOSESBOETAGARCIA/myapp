import 'package:flutter/material.dart';

/// Data model for a barber service or product item.
class BarberService {
  final String titulo;
  final String subtitulo;
  final String url;
  final int estrellas;

  const BarberService({
    required this.titulo,
    required this.subtitulo,
    required this.url,
    required this.estrellas,
  });
}

/// The main application widget, providing the MaterialApp and Scaffold structure.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Servicios de Barbería',
      theme: ThemeData(
        primarySwatch: Colors.brown,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF8B6914), // Barbershop gold color for AppBar
        ),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Servicios de Barbería'),
        ),
        body: const GridNegocio(),
      ),
    );
  }
}

class GridNegocio extends StatelessWidget {
  const GridNegocio({super.key});

  /// The list of barber services and products.
  /// Initialized as a static final member to ensure it's created once
  /// and not within the build method, adhering to data initialization requirements.
  static final List<BarberService> items = <BarberService>[
    BarberService(
      titulo: "Corte Clásico",
      subtitulo: "\$80 MXN",
      url: "https://images.unsplash.com/photo-1503951914875-452162b0f3f1?w=400",
      estrellas: 5,
    ),
    BarberService(
      titulo: "Corte + Barba",
      subtitulo: "\$150 MXN",
      url: "https://images.unsplash.com/photo-1621605815971-fbc98d665033?w=400",
      estrellas: 5,
    ),
    BarberService(
      titulo: "Afeitado Navaja",
      subtitulo: "\$120 MXN",
      url: "https://images.unsplash.com/photo-1599351431202-1e0f0137899a?w=400",
      estrellas: 5,
    ),
    BarberService(
      titulo: "Degradado",
      subtitulo: "\$100 MXN",
      url: "https://images.unsplash.com/photo-1622286342621-4bd786c2447c?w=400",
      estrellas: 4,
    ),
    BarberService(
      titulo: "Tinte de Cabello",
      subtitulo: "\$200 MXN",
      url: "https://images.unsplash.com/photo-1560066984-138dadb4c035?w=400",
      estrellas: 5,
    ),
    BarberService(
      titulo: "Corte Infantil",
      subtitulo: "\$60 MXN",
      url: "https://images.unsplash.com/photo-1503951914875-452162b0f3f1?w=400",
      estrellas: 5,
    ),
    BarberService(
      titulo: "Arreglo de Barba",
      subtitulo: "\$80 MXN",
      url: "https://images.unsplash.com/photo-1580618672591-eb180b1a973f?w=400",
      estrellas: 4,
    ),
    BarberService(
      titulo: "Tratamiento Capilar",
      subtitulo: "\$180 MXN",
      url: "https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?w=400",
      estrellas: 5,
    ),
    BarberService(
      titulo: "Pomada Fijadora",
      subtitulo: "\$120 MXN",
      url: "https://images.unsplash.com/photo-1585751119414-ef2636f8aede?w=400",
      estrellas: 4,
    ),
    BarberService(
      titulo: "Aceite para Barba",
      subtitulo: "\$150 MXN",
      url: "https://images.unsplash.com/photo-1626808642875-0aa545482dfb?w=400",
      estrellas: 5,
    ),
    BarberService(
      titulo: "Shampoo Premium",
      subtitulo: "\$200 MXN",
      url: "https://images.unsplash.com/photo-1556228578-8c89e6adf883?w=400",
      estrellas: 4,
    ),
    BarberService(
      titulo: "Cera Mate",
      subtitulo: "\$130 MXN",
      url: "https://images.unsplash.com/photo-1571781926291-c477ebfd024b?w=400",
      estrellas: 5,
    ),
    BarberService(
      titulo: "Paquete Novio",
      subtitulo: "\$350 MXN",
      url: "https://images.unsplash.com/photo-1493256338651-d82f7acb2b38?w=400",
      estrellas: 5,
    ),
    BarberService(
      titulo: "Membresía Mensual",
      subtitulo: "\$500 MXN",
      url: "https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?w=400",
      estrellas: 5,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: items.length,
      itemBuilder: (BuildContext context, int i) {
        final BarberService item = items[i];

        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: const <BoxShadow>[
              BoxShadow(color: Colors.black12, blurRadius: 4),
            ],
          ),
          child: Column(
            children: <Widget>[
              // IMAGEN
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(15),
                  ),
                  child: Image.network(
                    item.url,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace) => Container(
                      color: Colors.grey[200],
                      child: const Center(
                        child: Icon(Icons.broken_image, size: 40, color: Colors.grey),
                      ),
                    ),
                  ),
                ),
              ),
              // INFO INFERIOR
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    // Fila 1: Título
                    Text(
                      item.titulo,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    // Fila 2: Precio
                    Text(
                      item.subtitulo,
                      style: const TextStyle(
                        color: Color(0xFF8B6914), // Dorado barbería
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    // Fila 3: Estrellas dinámicas
                    Row(
                      children: List<Widget>.generate(5, (int starIndex) {
                        return Icon(
                          Icons.star,
                          color: starIndex < item.estrellas ? Colors.amber : Colors.grey[300],
                          size: 14,
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

void main() {
  runApp(const MyApp());
}