import 'package:flutter/material.dart';
import 'dart:async';
import 'teaching_page.dart';
import 'select_time_page.dart';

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
        '/meditacion': (context) => const PantallaInicio(),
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
  int _segundosRestantes = 60;
  bool _estaMeditando = false;
  Timer? _timer;

  // Botón para elegir tiempo
  Widget _botonTiempo(int segundos, String texto) {
    return ElevatedButton(
      onPressed: _estaMeditando
          ? null
          : () {
              setState(() {
                _segundosRestantes = segundos;
              });
            },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF4A7856),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text(
        texto,
        style: const TextStyle(color: Colors.white),
      ),
    );
  }

  // Convertir segundos → MM:SS
  String _formatearTiempo(int segundos) {
    final minutos = segundos ~/ 60;
    final seg = segundos % 60;

    final minStr = minutos.toString().padLeft(2, '0');
    final segStr = seg.toString().padLeft(2, '0');

    return '$minStr:$segStr';
  }

  // Iniciar temporizador
  void _iniciarMeditacion() {
    if (_estaMeditando) return;

    setState(() {
      _estaMeditando = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_segundosRestantes == 0) {
        timer.cancel();
        setState(() {
          _estaMeditando = false;
        });
      } else {
        setState(() {
          _segundosRestantes--;
        });
      }
    });
  }

  // Detener temporizador
  void _detenerMeditacion() {
    _timer?.cancel();
    setState(() {
      _estaMeditando = false;
    });
  }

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
              // Contenido principal
              Center(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Icono decorativo
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                const Color(0xFF9BC98B),  // Verde pastel
                                const Color(0xFF7BA86D),  // Verde más oscuro
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF9BC98B)
                                    .withOpacity(0.3),
                                blurRadius: 20,
                                spreadRadius: 8,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.self_improvement,
                            size: 60,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 40),
                        // Título
                        const Text(
                          'Bosque Zen',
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
                                '🧘',
                                style: TextStyle(fontSize: 40),
                              ),
                              SizedBox(height: 12),
                              Text(
                                'Conecta contigo mismo a través de la meditación consciente.\n\nDeja que cada respiración te lleve más profundo hacia la paz.',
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
                                  'Iniciar Meditación',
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
