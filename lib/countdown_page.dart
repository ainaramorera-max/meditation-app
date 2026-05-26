import 'package:flutter/material.dart';
import 'dart:async';

class CountdownPage extends StatefulWidget {
  const CountdownPage({super.key});

  // Variable estatica para almacenar el tiempo seleccionado
  static int selectedSeconds = 300; // 5 minutos por defecto

  @override
  State<CountdownPage> createState() => _CountdownPageState();
}

class _CountdownPageState extends State<CountdownPage>
    with TickerProviderStateMixin {
  late int _remainingSeconds;
  late Timer _timer;
  bool _isRunning = false;
  late AnimationController _breatheController;
  late AnimationController _fadeController;

  @override
  void initState() {
    super.initState();
    _remainingSeconds = CountdownPage.selectedSeconds;

    // Animacion de respiracion - ciclo suave de expansion y contraccion
    _breatheController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat(reverse: true);

    // Animacion para fade in del boton
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..forward();

    _startCountdown();
  }

  void _startCountdown() {
    if (_isRunning) return;

    setState(() {
      _isRunning = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_remainingSeconds > 0) {
          _remainingSeconds--;
        } else {
          _timer.cancel();
          _isRunning = false;
          _showCompletionDialog();
        }
      });
    });
  }

  void _pauseCountdown() {
    if (!_isRunning) return;
    _timer.cancel();
    setState(() {
      _isRunning = false;
    });
  }

  void _resumeCountdown() {
    if (_isRunning) return;
    _startCountdown();
  }

  void _stopCountdown() {
    _timer.cancel();
    Navigator.of(context).pushReplacementNamed('/');
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Meditacion completada'),
          content: const Text('Excelente trabajo. Tu sesion de meditacion ha finalizado.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pushReplacementNamed('/');
              },
              child: const Text('Volver al inicio'),
            ),
          ],
        );
      },
    );
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    final minStr = minutes.toString().padLeft(2, '0');
    final secStr = secs.toString().padLeft(2, '0');
    return '$minStr:$secStr';
  }

  @override
  void dispose() {
    if (_isRunning) {
      _timer.cancel();
    }
    _breatheController.dispose();
    _fadeController.dispose();
    super.dispose();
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
              const Color(0xFFD9E8D8), // Verde muy suave
              const Color(0xFFE8DCC8), // Marron suave
              const Color(0xFFF0E4D4), // Marron muy claro
            ],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Decoraciones de fondo - elementos acuarela
              Positioned(
                top: -60,
                right: -40,
                child: Opacity(
                  opacity: 0.08,
                  child: Icon(
                    Icons.eco,
                    size: 200,
                    color: const Color(0xFF5B7A52),
                  ),
                ),
              ),
              Positioned(
                bottom: -80,
                left: -50,
                child: Opacity(
                  opacity: 0.07,
                  child: Icon(
                    Icons.eco,
                    size: 200,
                    color: const Color(0xFF9BC98B),
                  ),
                ),
              ),
              Positioned(
                top: 40,
                left: 30,
                child: Opacity(
                  opacity: 0.06,
                  child: Icon(
                    Icons.eco,
                    size: 100,
                    color: const Color(0xFF7BA86D),
                  ),
                ),
              ),
              // Contenido principal
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(),
                    // Circulo animado con cuenta atras
                    ScaleTransition(
                      scale: Tween<double>(begin: 0.85, end: 1.15)
                          .animate(_breatheController),
                      child: Container(
                        width: 240,
                        height: 240,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              const Color(0xFF9BC98B),
                              const Color(0xFF7BA86D),
                              const Color(0xFF5B7A52),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF9BC98B).withOpacity(0.6),
                              blurRadius: 40,
                              spreadRadius: 15,
                            ),
                            BoxShadow(
                              color: const Color(0xFF7BA86D).withOpacity(0.3),
                              blurRadius: 20,
                              spreadRadius: 8,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                _formatTime(_remainingSeconds),
                                style: const TextStyle(
                                  fontSize: 72,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  letterSpacing: 2,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                _isRunning ? 'Meditando...' : 'En pausa',
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.white70,
                                  letterSpacing: 1,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    // Botones de control
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Boton pausa/reanudar
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                const Color(0xFF9BC98B),
                                const Color(0xFF7BA86D),
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF9BC98B).withOpacity(0.4),
                                blurRadius: 15,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: _isRunning ? _pauseCountdown : _resumeCountdown,
                              borderRadius: BorderRadius.circular(60),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Icon(
                                  _isRunning ? Icons.pause : Icons.play_arrow,
                                  color: Colors.white,
                                  size: 32,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 24),
                        // Boton Stop
                        FadeTransition(
                          opacity: _fadeController,
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xFFE8A87C).withOpacity(0.8),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFFE8A87C).withOpacity(0.4),
                                  blurRadius: 15,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: _stopCountdown,
                                borderRadius: BorderRadius.circular(60),
                                child: const Padding(
                                  padding: EdgeInsets.all(16),
                                  child: Icon(
                                    Icons.stop,
                                    color: Colors.white,
                                    size: 32,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 60),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
