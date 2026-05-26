import 'package:flutter/material.dart';

class TeachingPage extends StatefulWidget {
  const TeachingPage({super.key});

  @override
  State<TeachingPage> createState() => _TeachingPageState();
}

class _TeachingPageState extends State<TeachingPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  final List<TeachingContent> _ensenanzas = [
    TeachingContent(
      texto:
          '"El pasado ya no es. El futuro aún no ha llegado. Solo existe este momento. En este preciso instante reside toda la vida, toda la paz, toda la verdad. Cuando la mente descansa en el presente, se disuelven las preocupaciones y surge la claridad."',
      origen: 'Budismo Zen',
      emoji: '🌿',
    ),
    TeachingContent(
      texto:
          '"En cada inhalación, recibimos la energía del universo. En cada exhalación, liberamos lo que ya no necesitamos. La respiración es el puente entre el cuerpo y el espíritu. Al dominar la respiración, dominas tu propia existencia."',
      origen: 'Tradicion Hindú - Pranayama',
      emoji: '🌬️',
    ),
    TeachingContent(
      texto:
          '"No luches contra la corriente de la vida. Como el agua que fluye alrededor de la piedra, sigue el camino natural. En la aceptacion descubriras fuerza. En la quietud, encontraras movimiento."',
      origen: 'Taoismo',
      emoji: '💧',
    ),
    TeachingContent(
      texto:
          '"Dentro de cada ser existe la semilla de la iluminacion. La meditacion no crea nada nuevo; simplemente quita los obstaculos para que brille tu verdadera naturaleza. Eres ya lo que buscas."',
      origen: 'Budismo Zen',
      emoji: '🌱',
    ),
  ];

  final int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final teaching = _ensenanzas[_currentIndex];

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
              const Color(0xFFD9E8D8),  // Verde muy suave
              const Color(0xFFE8DCC8),  // Marrón muy suave
            ],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Decoraciones de fondo
              Positioned(
                top: -30,
                right: -30,
                child: Opacity(
                  opacity: 0.06,
                  child: Icon(
                    Icons.eco,
                    size: 200,
                    color: const Color(0xFF5B7A52),
                  ),
                ),
              ),
              Positioned(
                bottom: -50,
                left: -50,
                child: Opacity(
                  opacity: 0.06,
                  child: Icon(
                    Icons.eco,
                    size: 180,
                    color: const Color(0xFF5B7A52),
                  ),
                ),
              ),
              // Contenido principal
              SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 20),
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        // Emoji grande
                        Text(
                          teaching.emoji,
                          style: const TextStyle(fontSize: 60),
                        ),
                        const SizedBox(height: 40),
                        // Separador decorativo
                        Container(
                          width: 60,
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
                        const SizedBox(height: 40),
                        // Texto de la enseñanza
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Colors.white.withOpacity(0.4),
                            border: Border.all(
                              color: const Color(0xFF9BC98B).withOpacity(0.3),
                              width: 1.5,
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                teaching.texto,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Color(0xFF3D5647),
                                  height: 1.8,
                                  letterSpacing: 0.3,
                                  fontStyle: FontStyle.italic,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 16),
                              // Separador
                              Container(
                                width: 40,
                                height: 1,
                                color: const Color(0xFF9BC98B).withOpacity(0.5),
                              ),
                              const SizedBox(height: 12),
                              // Origen de la ensenanza
                              Text(
                                'Inspirado en: ${teaching.origen}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF7BA86D),
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.5,
                                ),
                                textAlign: TextAlign.center,
                              ),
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
                                Navigator.of(context)
                                    .pushReplacementNamed('/select-time');
                              },
                              borderRadius: BorderRadius.circular(16),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 50, vertical: 16),
                                child: Text(
                                  'Comenzar',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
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

class TeachingContent {
  final String texto;
  final String origen;
  final String emoji;

  TeachingContent({
    required this.texto,
    required this.origen,
    required this.emoji,
  });
}
