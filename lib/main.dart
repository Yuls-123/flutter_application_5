import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App del Clima - Quito',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const PantallaPrincipal(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// PANTALLA PRINCIPAL
class PantallaPrincipal extends StatelessWidget {
  const PantallaPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clima en Quito'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Container(
          // Container: Widget contenedor con decoración
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              // Degradado para clima andino
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.blue.shade300, Colors.green.shade300],
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                spreadRadius: 5,
                blurRadius: 7,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            // Column: Organiza widgets verticalmente
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon: Widget para mostrar icono de clima quiteño
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.wb_cloudy, // Clima típico de Quito (variable)
                  size: 80,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              // Text: Widget para mostrar texto
              const Text(
                'Quito, Ecuador',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '19°C', // Temperatura típica de Quito
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.white.withOpacity(0.9),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Parcialmente nublado',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 30),
              // ElevatedButton: Botón para navegar
              ElevatedButton.icon(
                onPressed: () {
                  // Navegación a la pantalla de detalles
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const PantallaDetalles()),
                  );
                },
                icon: const Icon(Icons.info),
                label: const Text('Ver detalles'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 15,
                  ),
                  textStyle: const TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// PANTALLA DE DETALLES
class PantallaDetalles extends StatelessWidget {
  const PantallaDetalles({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalles - Quito'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        // ListView: Widget para contenido desplazable
        padding: const EdgeInsets.all(16),
        children: [
          // SECCIÓN DE INFORMACIÓN DETALLADA - Clima quiteño
          Container(
            // Container: Tarjeta de información
            margin: const EdgeInsets.only(bottom: 20),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Clima Actual en Quito',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                const Divider(height: 30),
                
                // Información de altitud (dato característico de Quito)
                Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.height, color: Colors.brown),
                      const SizedBox(width: 10),
                      const Text(
                        'Altitud: 2850 msnm',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Row: Organiza widgets horizontalmente
                Row(
                  children: [
                    // Información de humedad (típica de Quito)
                    Expanded(
                      child: Column(
                        children: [
                          const Icon(Icons.water_drop,
                              size: 40, color: Colors.blue),
                          const SizedBox(height: 8),
                          const Text(
                            'Humedad',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            '78%', // Humedad típica Quito
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Información de viento
                    Expanded(
                      child: Column(
                        children: [
                          const Icon(Icons.air, size: 40, color: Colors.grey),
                          const SizedBox(height: 8),
                          const Text(
                            'Viento',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            '12 km/h', // Viento moderado en Quito
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Información de UV (importante en Quito por altitud)
                    Expanded(
                      child: Column(
                        children: [
                          const Icon(Icons.wb_sunny,
                              size: 40, color: Colors.orange),
                          const SizedBox(height: 8),
                          const Text(
                            'Índice UV',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            '8 (Alto)', // UV alto por altitud
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // SECCIÓN DE PRONÓSTICO PARA QUITO
          Container(
            // Container: Tarjeta de pronóstico
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Pronóstico Quito - 5 días',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                const Divider(height: 30),
                
                // Nota sobre el clima de Quito
                Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.amber, size: 20),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Clima primaveral todo el año, temperaturas frescas en la noche',
                          style: TextStyle(fontSize: 12, color: Colors.amber),
                        ),
                      ),
                    ],
                  ),
                ),
                
                // ListView.builder: Para listas dinámicas con datos de Quito
                ListView.builder(
                  shrinkWrap: true, // Para usar dentro de otro ListView
                  physics: const NeverScrollableScrollPhysics(), // Desactiva scroll interno
                  itemCount: 5, // Número de días
                  itemBuilder: (context, index) {
                    // Datos simulados para Quito
                    final dias = ['Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes'];
                    
                    // Temperaturas típicas de Quito (frescas en la mañana/noche)
                    final temperaturas = [19, 20, 18, 19, 20];
                    
                    // Clima variable típico de Quito
                    final condiciones = [
                      'Parcialmente nublado',
                      'Lluvia ligera',
                      'Nublado',
                      'Soleado', 
                      'Parcialmente nublado'
                    ];
                    
                    final iconos = [
                      Icons.wb_cloudy,
                      Icons.grain,
                      Icons.cloud,
                      Icons.wb_sunny,
                      Icons.wb_cloudy
                    ];
                    
                    final coloresIcono = [
                      Colors.grey,
                      Colors.blue,
                      Colors.grey,
                      Colors.yellow,
                      Colors.grey
                    ];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.grey.shade200,
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                dias[index],
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(
                                    iconos[index],
                                    color: coloresIcono[index],
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '${temperaturas[index]}°C',
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blue,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                condiciones[index],
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 20),
          
          // Información adicional sobre Quito
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.green.shade200),
            ),
            child: const Row(
              children: [
                Icon(Icons.location_city, color: Colors.green),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Quito, "La Carita de Dios" - Clima templado andino, '
                    'temperaturas entre 10°C y 25°C durante el año',
                    style: TextStyle(fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 20),
          
          // Botón para volver
          Center(
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context); // Volver a la pantalla anterior
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text('Volver al clima actual'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}