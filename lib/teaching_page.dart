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
      titulo: 'El Ahora Eterno',
      autor: 'Tradición Budista',
      texto:
          '"El pasado ya no es. El futuro aún no ha llegado. Solo existe este momento. En este preciso instante reside toda la vida, toda la paz, toda la verdad. Cuando la mente descansa en el presente, se disuelven las preocupaciones y surge la claridad."',
      emoji: '🌿',
    ),
    TeachingContent(
      titulo: 'La Respiración Cósmica',
      autor: 'Tradición Hindú (Pranayama)',
      texto:
          '"En cada inhalación, recibimos la energía del universo. En cada exhalación, liberamos lo que ya no necesitamos. La respiración es el puente entre el cuerpo y el espíritu. Al dominar la respiración, dominas tu propia existencia."',
      emoji: '🌬️',
    ),
    TeachingContent(
      titulo: 'El Camino del Medio',
      autor: 'Tradición Taoísta',
      texto:
          '"No luches contra la corriente de la vida. Como el agua que fluye alrededor de la piedra, sigue el camino natural. En la aceptación descubrirás fuerza. En la quietud, encontrarás movimiento."',
      emoji: '💧',
    ),
    TeachingContent(
      titulo: 'La Semilla de Iluminación',
      autor: 'Tradición Budista Zen',
      texto:
          '"Dentro de cada ser existe la semilla de la iluminación. La meditación no crea nada nuevo; simplemente quita los obstáculos para que brille tu verdadera naturaleza. Eres ya lo que buscas."',
      emoji: '🌱',
    ),
  ];

  int _currentIndex = 0;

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

  void _nextTeaching() {
    setState(() {
      _animationController.reset();
      _currentIndex = (_currentIndex + 1) % _ensenanzas.length;
      _animationController.forward();
    });
  }

  void _previousTeaching() {
    setState(() {
      _animationController.reset();
      _currentIndex =
          (_currentIndex - 1 + _ensenanzas.length) % _ensenanzas.length;
      _animationController.forward();
    });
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
        title: const Text(
          'Enseñanza del Día',
          style: TextStyle(
            color: Color(0xFF5B7A52),
            fontWeight: FontWeight.bold,
            fontSize: 20,
            letterSpacing: 0.5,
          ),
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
                        const SizedBox(height: 30),
                        // Título
                        Text(
                          teaching.titulo,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF5B7A52),
                            letterSpacing: 0.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        // Autor
                        Text(
                          teaching.autor,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFFC89968),
                            fontStyle: FontStyle.italic,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.3,
                          ),
                          textAlign: TextAlign.center,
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
                          child: Text(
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
                        ),
                        const SizedBox(height: 50),
                        // Indicador de página
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            _ensenanzas.length,
                            (index) => Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 6),
                              child: Container(
                                width: index == _currentIndex ? 24 : 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  color: index == _currentIndex
                                      ? const Color(0xFF9BC98B)
                                      : const Color(0xFF9BC98B)
                                          .withOpacity(0.3),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 40),
                        // Botones de navegación
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ElevatedButton.icon(
                              onPressed: _previousTeaching,
                              icon: const Icon(Icons.arrow_back),
                              label: const Text('Anterior'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    const Color(0xFF9BC98B).withOpacity(0.7),
                                foregroundColor: const Color(0xFF5B7A52),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 12),
                              ),
                            ),
                            ElevatedButton.icon(
                              onPressed: _nextTeaching,
                              label: const Text('Siguiente'),
                              icon: const Icon(Icons.arrow_forward),
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    const Color(0xFF9BC98B).withOpacity(0.7),
                                foregroundColor: const Color(0xFF5B7A52),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 12),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 30),
                        // Botón "Elegir tiempo"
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
                                  'Elegir Tiempo',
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
  final String titulo;
  final String autor;
  final String texto;
  final String emoji;

  TeachingContent({
    required this.titulo,
    required this.autor,
    required this.texto,
    required this.emoji,
  });
}
