import 'package:flutter/material.dart';
import 'teaching_page.dart';
import 'select_time_page.dart';
import 'countdown_page.dart';
import 'progress_page.dart';

void main() {
  runApp(const MeditacionApp());
}

class MeditacionApp extends StatelessWidget {
  const MeditacionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meditación',
      theme: ThemeData(
        fontFamily: 'Nunito',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4A7856),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const PantallaInicio(),
        '/teaching': (context) => const TeachingPage(),
        '/select-time': (context) => const SelectTimePage(),
        '/countdown': (context) => const CountdownPage(),
        '/progress': (context) => const ProgressPage(),
      },
    );
  }
}

class PantallaInicio extends StatefulWidget {
  const PantallaInicio({super.key});

  @override
  State<PantallaInicio> createState() => _PantallaInicioState();
}

class _PantallaInicioState extends State<PantallaInicio> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFFE8D7C3),  // Marrón claro
              const Color(0xFFF0E4D4),  // Marrón muy claro
              const Color(0xFFE8DCC8),  // Marrón suave
              const Color(0xFFD9E8D8),  // Verde pastel
            ],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Decoraciones de fondo - árboles
              Positioned(
                top: -50,
                right: -40,
                child: Opacity(
                  opacity: 0.12,
                  child: CustomPaint(
                    size: const Size(200, 280),
                    painter: ArbolDecorador(),
                  ),
                ),
              ),
              Positioned(
                bottom: -80,
                left: -50,
                child: Opacity(
                  opacity: 0.1,
                  child: CustomPaint(
                    size: const Size(200, 280),
                    painter: ArbolDecorador(),
                  ),
                ),
              ),
              // Elementos decorativos adicionales estilo acuarela
              Positioned(
                top: 40,
                left: 20,
                child: Opacity(
                  opacity: 0.08,
                  child: Icon(
                    Icons.eco,
                    size: 80,
                    color: const Color(0xFF9BC98B),
                  ),
                ),
              ),
              Positioned(
                bottom: 100,
                right: 30,
                child: Opacity(
                  opacity: 0.07,
                  child: Icon(
                    Icons.water_drop,
                    size: 60,
                    color: const Color(0xFF5B7A52),
                  ),
                ),
              ),
              Positioned(
                top: 60,
                right: 40,
                child: Opacity(
                  opacity: 0.06,
                  child: Icon(
                    Icons.eco,
                    size: 70,
                    color: const Color(0xFFC89968),
                  ),
                ),
              ),
              // Contenido principal
              Center(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 20),
                        // Título
                        const Text(
                          'Bubiterapia',
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF5B7A52),
                            letterSpacing: 1,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        // Subtítulo
                        const Text(
                          'Tu espacio de paz interior',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFFC89968),
                            fontStyle: FontStyle.italic,
                            letterSpacing: 0.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        // Separador decorativo
                        Container(
                          width: 80,
                          height: 2,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.transparent,
                                const Color(0xFF9BC98B),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 50),
                        // Descripción
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Colors.white.withOpacity(0.35),
                            border: Border.all(
                              color: const Color(0xFF9BC98B).withOpacity(0.3),
                              width: 1.5,
                            ),
                          ),
                          child: const Column(
                            children: [
                              Text(
                                'Respira profundo. Tu paz interior te espera.',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF5B7A52),
                                  height: 1.6,
                                  letterSpacing: 0.3,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 60),
                        // BOTÓN INICIAR MEDITACIÓN
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              colors: [
                                const Color(0xFF9BC98B),
                                const Color(0xFF7BA86D),
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF9BC98B)
                                    .withOpacity(0.4),
                                blurRadius: 25,
                                spreadRadius: 8,
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () {
                                Navigator.pushNamed(context, '/teaching');
                              },
                              borderRadius: BorderRadius.circular(16),
                              child: const Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 60, vertical: 18),
                                child: Text(
                                  'Comenzar',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        // Botón "Progreso"
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            gradient: LinearGradient(
                              colors: [
                                const Color(0xFFB5D9A5),
                                const Color(0xFFA8CEAA),
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF9BC98B)
                                    .withOpacity(0.25),
                                blurRadius: 12,
                                spreadRadius: 3,
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () {
                                Navigator.pushNamed(context, '/progress');
                              },
                              borderRadius: BorderRadius.circular(12),
                              child: const Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 40, vertical: 12),
                                child: Text(
                                  'Progreso',
                                  style: TextStyle(
                                    color: Color(0xFF5B7A52),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Pintor personalizado para dibujar un árbol decorativo
class ArbolDecorador extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Tronco
    final troncoPaint = Paint()
      ..color = const Color(0xFF8B7355).withOpacity(0.7)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(size.width / 2, size.height * 0.4),
      Offset(size.width / 2, size.height * 0.85),
      troncoPaint,
    );

    // Copa del árbol (círculos suaves)
    final foliagePaint = Paint()
      ..color = const Color(0xFF9BC98B).withOpacity(0.85)
      ..style = PaintingStyle.fill;

    // Círculo superior (más grande)
    canvas.drawCircle(
      Offset(size.width / 2, size.height * 0.25),
      size.width * 0.35,
      foliagePaint,
    );

    // Círculo medio izquierda
    canvas.drawCircle(
      Offset(size.width * 0.3, size.height * 0.45),
      size.width * 0.3,
      foliagePaint,
    );

    // Círculo medio derecha
    canvas.drawCircle(
      Offset(size.width * 0.7, size.height * 0.45),
      size.width * 0.3,
      foliagePaint,
    );

    // Círculo inferior izquierda
    canvas.drawCircle(
      Offset(size.width * 0.35, size.height * 0.65),
      size.width * 0.25,
      foliagePaint,
    );

    // Círculo inferior derecha
    canvas.drawCircle(
      Offset(size.width * 0.65, size.height * 0.65),
      size.width * 0.25,
      foliagePaint,
    );
  }

  @override
  bool shouldRepaint(ArbolDecorador oldDelegate) => false;
}
