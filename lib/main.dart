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
      backgroundColor: const Color(0xFFE8F3EC),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Meditación Zen',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2F4F3E),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Respira. Suelta. Conecta.',
              style: TextStyle(
                fontSize: 18,
                color: Color(0xFF4A7856),
              ),
            ),
            const SizedBox(height: 40),

            // TEMPORIZADOR
            Text(
              _formatearTiempo(_segundosRestantes),
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2F4F3E),
              ),
            ),

            const SizedBox(height: 40),

            // BOTONES DE TIEMPO
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _botonTiempo(60, '1 min'),
                const SizedBox(width: 10),
                _botonTiempo(180, '3 min'),
                const SizedBox(width: 10),
                _botonTiempo(300, '5 min'),
              ],
            ),

            const SizedBox(height: 40),

            // BOTÓN INICIAR MEDITACIÓN (Navega a Enseñanza)
            ElevatedButton(
              onPressed: _estaMeditando ? _detenerMeditacion : () {
                Navigator.pushNamed(context, '/teaching');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    _estaMeditando ? Colors.red : const Color(0xFF4A7856),
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                _estaMeditando ? 'Detener' : 'Iniciar Meditación',
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
