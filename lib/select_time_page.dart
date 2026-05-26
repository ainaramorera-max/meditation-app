import 'package:flutter/material.dart';
import 'countdown_page.dart';

class SelectTimePage extends StatefulWidget {
  const SelectTimePage({super.key});

  @override
  State<SelectTimePage> createState() => _SelectTimePageState();
}

class _SelectTimePageState extends State<SelectTimePage>
    with SingleTickerProviderStateMixin {
  int _selectedTime = 300; // 5 minutos por defecto
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  Widget _botonTiempo(int segundos, String texto) {
    final isSeleccionado = _selectedTime == segundos;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTime = segundos;
        });
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: isSeleccionado
              ? LinearGradient(
                  colors: [
                    const Color(0xFF9BC98B),
                    const Color(0xFF7BA86D),
                  ],
                )
              : LinearGradient(
                  colors: [
                    const Color(0xFFB5D9A5),
                    const Color(0xFFA8CEAA),
                  ],
                ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF9BC98B)
                  .withOpacity(isSeleccionado ? 0.3 : 0.1),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              setState(() {
                _selectedTime = segundos;
              });
            },
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              child: Text(
                texto,
                style: TextStyle(
                  color: const Color(0xFF5B7A52),
                  fontWeight:
                      isSeleccionado ? FontWeight.bold : FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _formatearTiempo(int segundos) {
    final minutos = segundos ~/ 60;
    final seg = segundos % 60;
    final minStr = minutos.toString().padLeft(2, '0');
    final segStr = seg.toString().padLeft(2, '0');
    return '$minStr:$segStr';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF5B7A52)),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFFE8D7C3),  // Marrón claro
              const Color(0xFFF0E4D4),  // Marrón muy claro
              const Color(0xFFD9D0E8),  // Azul muy suave
            ],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Decoraciones de fondo - hojas y ramas
              Positioned(
                top: -40,
                right: -20,
                child: Opacity(
                  opacity: 0.1,
                  child: Icon(Icons.eco, size: 150, color: const Color(0xFF8B7355)),
                ),
              ),
              Positioned(
                top: 20,
                left: -30,
                child: Opacity(
                  opacity: 0.08,
                  child: Icon(Icons.eco, size: 120, color: const Color(0xFF9BC98B)),
                ),
              ),
              Positioned(
                bottom: -50,
                right: -40,
                child: Opacity(
                  opacity: 0.09,
                  child: Icon(Icons.eco, size: 180, color: const Color(0xFFC89968)),
                ),
              ),
              Positioned(
                bottom: 100,
                left: -50,
                child: Opacity(
                  opacity: 0.07,
                  child: Icon(Icons.eco, size: 140, color: const Color(0xFF8B7355)),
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
                        // Contador de tiempo seleccionado
                        ScaleTransition(
                          scale: Tween<double>(begin: 0.95, end: 1.05)
                              .animate(_pulseController),
                          child: Container(
                            width: 160,
                            height: 160,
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
                                  color: const Color(0xFF9BC98B)
                                      .withOpacity(0.5),
                                  blurRadius: 30,
                                  spreadRadius: 12,
                                ),
                                BoxShadow(
                                  color: const Color(0xFF7BA86D)
                                      .withOpacity(0.3),
                                  blurRadius: 15,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                            child: Center(
                              child: Text(
                                _formatearTiempo(_selectedTime),
                                style: const TextStyle(
                                  fontSize: 52,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  letterSpacing: 1,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 50),
                        // Subtítulo
                        const Text(
                          'Selecciona la duración',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFFC89968),
                            fontStyle: FontStyle.italic,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 50),
                        // Botones de tiempo
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Colors.white.withOpacity(0.3),
                            border: Border.all(
                              color: const Color(0xFFC89968).withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceEvenly,
                            children: [
                              _botonTiempo(300, '5 min'),
                              _botonTiempo(600, '10 min'),
                              _botonTiempo(900, '15 min'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 60),
                        // Botón "Comenzar"
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFF9BC98B),
                                Color(0xFF7BA86D),
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF9BC98B)
                                    .withOpacity(0.4),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () {
                                CountdownPage.selectedSeconds = _selectedTime;
                                Navigator.of(context)
                                    .pushReplacementNamed('/countdown');
                              },
                              borderRadius: BorderRadius.circular(16),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 50, vertical: 16),
                                child: Text(
                                  'Comenzar',
                                  style: const TextStyle(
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
