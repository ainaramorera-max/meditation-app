import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {
  List<String> _meditatedDays = [];
  final int _currentMonth = DateTime.now().month;
  final int _currentYear = DateTime.now().year;

  @override
  void initState() {
    super.initState();
    _loadMeditatedDays();
  }

  Future<void> _loadMeditatedDays() async {
    final prefs = await SharedPreferences.getInstance();
    final savedDays = prefs.getStringList('meditatedDays') ?? [];

    setState(() {
      _meditatedDays = savedDays;
    });
  }

  bool _isMeditatedDay(int day) {
    final dateStr = '$_currentYear-${_currentMonth.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}';
    return _meditatedDays.contains(dateStr);
  }

  int _getMeditatedDaysThisMonth() {
    final monthStr = '$_currentYear-${_currentMonth.toString().padLeft(2, '0')}';
    return _meditatedDays
        .where((date) => date.startsWith(monthStr))
        .length;
  }

  int _getDaysInMonth(int month, int year) {
    if (month == DateTime.february) {
      final isLeapYear = (year % 4 == 0 && year % 100 != 0) || year % 400 == 0;
      return isLeapYear ? 29 : 28;
    }
    return [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31][month - 1];
  }

  int _getFirstDayOfMonth(int month, int year) {
    return DateTime(year, month, 1).weekday;
  }

  String _getMonthName(int month) {
    const months = [
      'Enero',
      'Febrero',
      'Marzo',
      'Abril',
      'Mayo',
      'Junio',
      'Julio',
      'Agosto',
      'Septiembre',
      'Octubre',
      'Noviembre',
      'Diciembre'
    ];
    return months[month - 1];
  }

  @override
  Widget build(BuildContext context) {
    final daysInMonth = _getDaysInMonth(_currentMonth, _currentYear);
    final firstDay = _getFirstDayOfMonth(_currentMonth, _currentYear);
    final meditatedDaysCount = _getMeditatedDaysThisMonth();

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
              const Color(0xFFD9E8D8), // Verde muy suave
              const Color(0xFFE8DCC8), // Marron suave
              const Color(0xFFF0E4D4), // Marron muy claro
            ],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Decoraciones de fondo - acuarela suave
              Positioned(
                top: -40,
                right: -30,
                child: Opacity(
                  opacity: 0.08,
                  child: Icon(
                    Icons.eco,
                    size: 180,
                    color: const Color(0xFF9BC98B),
                  ),
                ),
              ),
              Positioned(
                bottom: -60,
                left: -40,
                child: Opacity(
                  opacity: 0.07,
                  child: Icon(
                    Icons.eco,
                    size: 150,
                    color: const Color(0xFF7BA86D),
                  ),
                ),
              ),
              Positioned(
                top: 60,
                left: 30,
                child: Opacity(
                  opacity: 0.06,
                  child: Icon(
                    Icons.water_drop,
                    size: 80,
                    color: const Color(0xFFC89968),
                  ),
                ),
              ),
              // Contenido principal
              SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      // Titulo
                      const Text(
                        'Tu camino de calma',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF5B7A52),
                          letterSpacing: 1,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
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
                      // Mes actual
                      Text(
                        '${_getMonthName(_currentMonth)} $_currentYear',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF7BA86D),
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 30),
                      // Calendario
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.white.withOpacity(0.4),
                          border: Border.all(
                            color: const Color(0xFF9BC98B).withOpacity(0.2),
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          children: [
                            // Dias de la semana
                            Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  _buildWeekdayHeader('Lun'),
                                  _buildWeekdayHeader('Mar'),
                                  _buildWeekdayHeader('Mie'),
                                  _buildWeekdayHeader('Jue'),
                                  _buildWeekdayHeader('Vie'),
                                  _buildWeekdayHeader('Sab'),
                                  _buildWeekdayHeader('Dom'),
                                ],
                              ),
                            ),
                            // Cuadricula de dias
                            GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 7,
                                mainAxisSpacing: 8,
                                crossAxisSpacing: 8,
                              ),
                              itemCount: 42, // 6 filas x 7 dias
                              itemBuilder: (context, index) {
                                final day = index - (firstDay - 1) + 1;

                                if (day < 1 || day > daysInMonth) {
                                  return Container();
                                }

                                final isMeditatedDay = _isMeditatedDay(day);

                                return Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isMeditatedDay
                                        ? const Color(0xFF9BC98B)
                                        : Colors.white.withOpacity(0.5),
                                    border: Border.all(
                                      color: const Color(0xFF9BC98B)
                                          .withOpacity(0.3),
                                      width: 1,
                                    ),
                                    boxShadow: isMeditatedDay
                                        ? [
                                            BoxShadow(
                                              color: const Color(0xFF9BC98B)
                                                  .withOpacity(0.3),
                                              blurRadius: 8,
                                              spreadRadius: 2,
                                            ),
                                          ]
                                        : [],
                                  ),
                                  child: Center(
                                    child: isMeditatedDay
                                        ? const Icon(
                                            Icons.check,
                                            color: Colors.white,
                                            size: 16,
                                          )
                                        : Text(
                                            '$day',
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF5B7A52),
                                            ),
                                          ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),
                      // Estadistica
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: const Color(0xFF9BC98B).withOpacity(0.15),
                          border: Border.all(
                            color: const Color(0xFF9BC98B).withOpacity(0.4),
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          children: [
                            Text(
                              'Has meditado $meditatedDaysCount dias este mes',
                              style: const TextStyle(
                                fontSize: 16,
                                color: Color(0xFF5B7A52),
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.3,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 12),
                            // Barra de progreso simple
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: LinearProgressIndicator(
                                value: meditatedDaysCount / daysInMonth,
                                minHeight: 6,
                                backgroundColor:
                                    const Color(0xFF9BC98B).withOpacity(0.2),
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  const Color(0xFF9BC98B),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),
                      // Mensaje motivacional
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.white.withOpacity(0.3),
                        ),
                        child: Text(
                          meditatedDaysCount == 0
                              ? 'Comienza tu camino hoy. Cada paso cuenta.'
                              : meditatedDaysCount < 10
                                  ? 'Vas muy bien. Sigue adelante.'
                                  : 'Eres increible. Mantén el ritmo.',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF7BA86D),
                            fontStyle: FontStyle.italic,
                            letterSpacing: 0.3,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeekdayHeader(String day) {
    return SizedBox(
      width: 40,
      child: Center(
        child: Text(
          day,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: Color(0xFF7BA86D),
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}
