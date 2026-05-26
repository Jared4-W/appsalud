import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {

  // =====================================================
  // INDEX NAVIGATION
  // =====================================================

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {

    final pages = [

      // INDEX 0
      const HomeDashboardPage(),

      // INDEX 1
      const HealthPage(),

      // INDEX 2
      const ActivityPage(),

      // INDEX 3
      const DevicesPage(),
    ];

    return Scaffold(

      backgroundColor: const Color(0xFFF8F8FA),

      body: pages[_currentIndex],

      // =====================================================
      // BOTTOM NAVIGATION
      // =====================================================

      bottomNavigationBar: BottomNavigationBar(

        currentIndex: _currentIndex,

        onTap: (index) {

          setState(() {

            _currentIndex = index;

          });
        },

        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,

        type: BottomNavigationBarType.fixed,

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Inicio',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Salud',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.show_chart),
            label: 'Actividad',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.devices_other),
            label: 'Dispositivos',
          ),
        ],
      ),
    );
  }
}

// =====================================================
// HOME PAGE
// =====================================================

class HomeDashboardPage extends StatelessWidget {
  const HomeDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;

    final width = size.width;
    final height = size.height;

    return SafeArea(

      child: SingleChildScrollView(

        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,
          vertical: height * 0.02,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // =====================================================
            // HEADER
            // =====================================================

            Text(
              '¡Hola, Ana! 👋',

              style: TextStyle(
                fontSize: width * 0.06,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            SizedBox(height: height * 0.005),

            Text(
              'Hoy es un gran día para cuidar de ti',

              style: TextStyle(
                fontSize: width * 0.032,
                color: Colors.black54,
              ),
            ),

            SizedBox(height: height * 0.03),

            // =====================================================
            // PASOS TITLE
            // =====================================================

            Text(
              'Pasos',

              style: TextStyle(
                fontSize: width * 0.035,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),

            SizedBox(height: height * 0.015),

            // =====================================================
            // STEPS CARD
            // =====================================================

            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                vertical: height * 0.03,
              ),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),

                border: Border.all(
                  color: Colors.grey.shade300,
                ),
              ),

              child: Column(
                children: [

                  SizedBox(
                    width: width * 0.32,
                    height: width * 0.32,

                    child: Stack(
                      alignment: Alignment.center,

                      children: [

                        SizedBox(
                          width: width * 0.32,
                          height: width * 0.32,

                          child: CircularProgressIndicator(
                            value: 0.84,
                            strokeWidth: 10,

                            backgroundColor: Colors.grey.shade200,

                            valueColor:
                            const AlwaysStoppedAnimation<Color>(
                              Color(0xFF20B2AA),
                            ),
                          ),
                        ),

                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [

                            Text(
                              '8,432',

                              style: TextStyle(
                                fontSize: width * 0.07,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),

                            SizedBox(height: height * 0.003),

                            Text(
                              '/10,000 pasos',

                              style: TextStyle(
                                fontSize: width * 0.025,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: height * 0.025),

            // =====================================================
            // STATS GRID
            // =====================================================

            Row(
              children: [

                Expanded(
                  child: _statCard(
                    icon: Icons.favorite_border,
                    iconColor: Colors.red,
                    title: 'Ritmo\ncardíaco',
                    value: '72 bpm',
                  ),
                ),

                SizedBox(width: width * 0.03),

                Expanded(
                  child: _statCard(
                    icon: Icons.nightlight_round,
                    iconColor: Colors.indigo,
                    title: 'Sueño',
                    value: '7h 30m',
                  ),
                ),
              ],
            ),

            SizedBox(height: height * 0.015),

            Row(
              children: [

                Expanded(
                  child: _statCard(
                    icon: Icons.local_fire_department,
                    iconColor: Colors.orange,
                    title: 'Calorías',
                    value: '420 kcal',
                  ),
                ),

                SizedBox(width: width * 0.03),

                Expanded(
                  child: _statCard(
                    icon: Icons.directions_run,
                    iconColor: Colors.green,
                    title: 'Minutos\nactivos',
                    value: '60 min',
                  ),
                ),
              ],
            ),

            SizedBox(height: height * 0.03),

            // =====================================================
            // RECOMMENDATIONS BUTTON
            // =====================================================

            GestureDetector(

              onTap: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const RecommendationsPage(),
                  ),
                );

              },

              child: Container(
                width: double.infinity,

                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.05,
                  vertical: height * 0.02,
                ),

                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF9C4DFF),
                      Color(0xFFFF43B5),
                    ],
                  ),

                  borderRadius: BorderRadius.circular(20),
                ),

                child: Row(
                  children: [

                    Container(
                      padding: const EdgeInsets.all(10),

                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),

                      child: const Icon(
                        Icons.auto_awesome,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),

                    SizedBox(width: width * 0.04),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [

                          Text(
                            'Recomendaciones',

                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: width * 0.036,
                            ),
                          ),

                          SizedBox(height: height * 0.003),

                          Text(
                            'Ver consejos personalizados',

                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: width * 0.028,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white,
                      size: 18,
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: height * 0.03),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// HEALTH PAGE
// =====================================================

class HealthPage extends StatelessWidget {
  const HealthPage({super.key});

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;

    final width = size.width;
    final height = size.height;

    return SafeArea(

      child: SingleChildScrollView(

        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,
          vertical: height * 0.02,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // =====================================================
            // HEADER
            // =====================================================

            // =====================================================
// HEADER
// =====================================================

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [

                Text(
                  'Salud',

                  style: TextStyle(
                    fontSize: width * 0.06,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                // =====================================================
                // PROFILE BUTTON
                // =====================================================

                GestureDetector(

                  onTap: () {

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ProfilePage(),
                      ),
                    );

                  },

                  child: CircleAvatar(
                    radius: 22,
                    backgroundColor: Colors.purple.shade100,

                    child: const Icon(
                      Icons.person_outline,
                      size: 22,
                      color: Colors.purple,
                    ),
                  ),
                ),
              ],
            ),

            /*Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [

                Text(
                  'Salud',

                  style: TextStyle(
                    fontSize: width * 0.06,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Row(
                  children: [

                    CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.grey.shade200,
                      child: const Icon(
                        Icons.search,
                        size: 18,
                      ),
                    ),

                    SizedBox(width: width * 0.03),

                    CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.purple.shade100,
                      child: const Icon(
                        Icons.person_outline,
                        size: 18,
                        color: Colors.purple,
                      ),
                    ),
                  ],
                ),
              ],
            ),*/

            SizedBox(height: height * 0.03),

            // =====================================================
            // HEALTH CARDS
            // =====================================================

            _healthCard(
              title: 'Ritmo cardíaco',
              value: '72',
              unit: 'bpm',
              icon: Icons.favorite_border,
              color: Colors.red,
            ),

            SizedBox(height: height * 0.025),

            _healthCard(
              title: 'Sueño',
              value: '7h 30m',
              unit: '',
              icon: Icons.nightlight_round,
              color: Colors.deepPurple,
            ),

            SizedBox(height: height * 0.025),

            _healthCard(
              title: 'Estrés',
              value: 'Nivel de estrés',
              unit: '',
              icon: Icons.show_chart,
              color: Colors.green,
            ),

            SizedBox(height: height * 0.025),

            _healthCard(
              title: 'Oxígeno en sangre',
              value: '98',
              unit: '%',
              icon: Icons.water_drop_outlined,
              color: Colors.blue,
            ),

            SizedBox(height: height * 0.03),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// ACTIVITY PAGE
// =====================================================

class ActivityPage extends StatelessWidget {
  const ActivityPage({super.key});

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;

    final width = size.width;
    final height = size.height;

    return SafeArea(

      child: SingleChildScrollView(

        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,
          vertical: height * 0.02,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // =====================================================
            // HEADER
            // =====================================================

            Text(
              'Actividad',

              style: TextStyle(
                fontSize: width * 0.06,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            SizedBox(height: height * 0.02),

            // =====================================================
            // FILTER TABS
            // =====================================================

            Container(
              padding: const EdgeInsets.all(4),

              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(14),
              ),

              child: Row(
                children: [

                  Expanded(
                    child: _activityTab(
                      title: 'Día',
                      selected: true,
                    ),
                  ),

                  Expanded(
                    child: _activityTab(
                      title: 'Semana',
                      selected: false,
                    ),
                  ),

                  Expanded(
                    child: _activityTab(
                      title: 'Mes',
                      selected: false,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: height * 0.03),

            // =====================================================
            // STEPS CARD
            // =====================================================

            Container(

              width: double.infinity,

              padding: EdgeInsets.all(width * 0.05),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(22),

                border: Border.all(
                  color: Colors.grey.shade300,
                ),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text(
                    'Pasos',

                    style: TextStyle(
                      fontSize: width * 0.035,
                      color: Colors.black87,
                    ),
                  ),

                  SizedBox(height: height * 0.02),

                  Text(
                    '8,432',

                    style: TextStyle(
                      fontSize: width * 0.09,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: height * 0.005),

                  Text(
                    'de 10,000 pasos',

                    style: TextStyle(
                      fontSize: width * 0.03,
                      color: Colors.grey,
                    ),
                  ),

                  SizedBox(height: height * 0.03),

                  // =====================================================
                  // WEEK BARS
                  // =====================================================

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [

                      _dayBar(
                        height: 60,
                        active: false,
                        label: 'L',
                      ),

                      _dayBar(
                        height: 75,
                        active: false,
                        label: 'M',
                      ),

                      _dayBar(
                        height: 68,
                        active: false,
                        label: 'X',
                      ),

                      _dayBar(
                        height: 82,
                        active: false,
                        label: 'J',
                      ),

                      _dayBar(
                        height: 70,
                        active: false,
                        label: 'V',
                      ),

                      _dayBar(
                        height: 92,
                        active: true,
                        label: 'S',
                      ),

                      _dayBar(
                        height: 65,
                        active: false,
                        label: 'D',
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: height * 0.025),

            // =====================================================
            // DISTANCE + CALORIES
            // =====================================================

            Row(
              children: [

                Expanded(
                  child: _activityInfoCard(
                    icon: Icons.show_chart,
                    color: Colors.green,
                    title: 'Distancia',
                    value: '6.2',
                    unit: 'km',
                  ),
                ),

                SizedBox(width: width * 0.03),

                Expanded(
                  child: _activityInfoCard(
                    icon: Icons.local_fire_department,
                    color: Colors.orange,
                    title: 'Calorías',
                    value: '420',
                    unit: 'kcal',
                  ),
                ),
              ],
            ),

            SizedBox(height: height * 0.025),

            // =====================================================
            // ACTIVE MINUTES
            // =====================================================

            Container(

              width: double.infinity,

              padding: EdgeInsets.all(width * 0.05),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(22),

                border: Border.all(
                  color: Colors.grey.shade300,
                ),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Container(
                    padding: const EdgeInsets.all(8),

                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),

                    child: const Icon(
                      Icons.timer_outlined,
                      color: Colors.green,
                      size: 18,
                    ),
                  ),

                  SizedBox(height: height * 0.02),

                  Text(
                    'Minutos activos',

                    style: TextStyle(
                      fontSize: width * 0.032,
                      color: Colors.black54,
                    ),
                  ),

                  SizedBox(height: height * 0.015),

                  RichText(
                    text: TextSpan(
                      children: [

                        TextSpan(
                          text: '60',

                          style: TextStyle(
                            fontSize: width * 0.07,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),

                        TextSpan(
                          text: ' min',

                          style: TextStyle(
                            fontSize: width * 0.03,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: height * 0.03),

                  // =====================================================
                  // PROGRESS BAR
                  // =====================================================

                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),

                    child: LinearProgressIndicator(
                      value: 0.6,
                      minHeight: 7,

                      backgroundColor: Colors.grey.shade300,

                      valueColor:
                      const AlwaysStoppedAnimation<Color>(
                        Colors.green,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: height * 0.03),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// DEVICES PAGE
// =====================================================

class DevicesPage extends StatelessWidget {
  const DevicesPage({super.key});

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;

    final width = size.width;
    final height = size.height;

    return SafeArea(

      child: SingleChildScrollView(

        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,
          vertical: height * 0.02,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // =====================================================
            // HEADER
            // =====================================================

            Text(
              'Dispositivos',

              style: TextStyle(
                fontSize: width * 0.06,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            SizedBox(height: height * 0.004),

            Text(
              'Gestiona tus dispositivos conectados',

              style: TextStyle(
                fontSize: width * 0.028,
                color: Colors.grey,
              ),
            ),

            SizedBox(height: height * 0.03),

            // =====================================================
            // CONNECTED DEVICES TITLE
            // =====================================================

            Text(
              'Dispositivos conectados',

              style: TextStyle(
                fontSize: width * 0.038,
                fontWeight: FontWeight.w600,
              ),
            ),

            SizedBox(height: height * 0.02),

            // =====================================================
            // WATCH CARD
            // =====================================================

            _deviceCard(
              icon: Icons.watch,
              iconBackground: const Color(0xFF111827),
              title: 'HealthSync Watch',
              status: 'Conectado',
              details: '85%    •    Bluetooth',
            ),

            SizedBox(height: height * 0.02),

            // =====================================================
            // TV CARD
            // =====================================================

            _deviceCard(
              icon: Icons.tv,
              iconBackground: const Color(0xFF2563EB),
              title: 'Smart TV',
              status: 'Conectado',
              details: 'WiFi',
            ),

            SizedBox(height: height * 0.03),

            // =====================================================
            // ADD DEVICE
            // =====================================================

            Text(
              'Agregar dispositivo',

              style: TextStyle(
                fontSize: width * 0.038,
                fontWeight: FontWeight.w600,
              ),
            ),

            SizedBox(height: height * 0.02),

            SizedBox(
              width: double.infinity,
              height: height * 0.06,

              child: ElevatedButton.icon(

                onPressed: () {

                  // TODO:
                  // Connect new device

                },

                icon: const Icon(
                  Icons.add,
                  size: 18,
                ),

                label: const Text(
                  'Conectar nuevo dispositivo',
                ),

                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2563EB),
                  foregroundColor: Colors.white,

                  elevation: 0,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),

            SizedBox(height: height * 0.03),

            // =====================================================
            // AVAILABLE DEVICES
            // =====================================================

            Text(
              'Dispositivos disponibles',

              style: TextStyle(
                fontSize: width * 0.038,
                fontWeight: FontWeight.w600,
              ),
            ),

            SizedBox(height: height * 0.02),

            // =====================================================
            // SEARCH BOX
            // =====================================================

            Container(

              width: double.infinity,

              padding: EdgeInsets.symmetric(
                horizontal: width * 0.05,
                vertical: height * 0.045,
              ),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(20),

                border: Border.all(
                  color: Colors.grey.shade300,
                  style: BorderStyle.solid,
                ),
              ),

              child: Column(
                children: [

                  CircleAvatar(
                    radius: 22,
                    backgroundColor: Colors.grey.shade200,

                    child: Icon(
                      Icons.bluetooth,
                      color: Colors.grey.shade500,
                      size: 28,
                    ),
                  ),

                  SizedBox(height: height * 0.02),

                  Text(
                    'Buscando dispositivos...',

                    style: TextStyle(
                      fontSize: width * 0.034,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: height * 0.01),

                  Text(
                    'Asegúrate de que el Bluetooth esté activado',

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      fontSize: width * 0.026,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: height * 0.03),

            // =====================================================
            // AUTO SYNC CARD
            // =====================================================

            Container(

              width: double.infinity,

              padding: EdgeInsets.all(width * 0.05),

              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),

                borderRadius: BorderRadius.circular(20),

                border: Border.all(
                  color: Colors.blue.shade200,
                ),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text(
                    'Sincronización automática',

                    style: TextStyle(
                      fontSize: width * 0.035,
                      fontWeight: FontWeight.w600,
                      color: Colors.blue.shade900,
                    ),
                  ),

                  SizedBox(height: height * 0.015),

                  Text(
                    'Tus datos se sincronizan automáticamente cada hora cuando los dispositivos están conectados.',

                    style: TextStyle(
                      fontSize: width * 0.028,
                      color: Colors.blue.shade700,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: height * 0.04),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// RECOMMENDATIONS PAGE
// =====================================================

class RecommendationsPage extends StatelessWidget {
  const RecommendationsPage({super.key});

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;

    final width = size.width;
    final height = size.height;

    return Scaffold(

      backgroundColor: const Color(0xFFF8F8FA),

      body: SafeArea(

        child: SingleChildScrollView(

          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.02,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              // =====================================================
              // HEADER
              // =====================================================

              Row(
                children: [

                  GestureDetector(

                    onTap: () {

                      Navigator.pop(context);

                    },

                    child: Container(
                      padding: const EdgeInsets.all(8),

                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        shape: BoxShape.circle,
                      ),

                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        size: 16,
                      ),
                    ),
                  ),

                  SizedBox(width: width * 0.04),

                  Text(
                    'Recomendaciones',

                    style: TextStyle(
                      fontSize: width * 0.055,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              SizedBox(height: height * 0.03),

              // =====================================================
              // RECOMMENDATION CARD
              // =====================================================

              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: const Color(0xFF10C981),
                  borderRadius: BorderRadius.circular(22),
                ),

                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),

                      child: Image.network(
                        'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?q=80&w=400',
                        width: 52,
                        height: 52,
                        fit: BoxFit.cover,
                      ),
                    ),

                    SizedBox(width: width * 0.04),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [

                          Text(
                            'Recomendación del día',

                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: width * 0.04,
                            ),
                          ),

                          SizedBox(height: height * 0.01),

                          Text(
                            '¡Excelente trabajo! Has cumplido 3 días consecutivos con tu meta.',

                            style: TextStyle(
                              color: Colors.white.withOpacity(0.95),
                              fontSize: width * 0.032,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: height * 0.03),

              // =====================================================
              // TITLE
              // =====================================================

              Text(
                'Consejos para ti',

                style: TextStyle(
                  fontSize: width * 0.042,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: height * 0.02),

              // =====================================================
              // TIPS
              // =====================================================

              _tipCard(
                icon: Icons.water_drop_outlined,
                color: Colors.blue,
                title: 'Bebe suficiente agua',
                subtitle: 'Mantente bien hidratado durante el día',
              ),

              SizedBox(height: height * 0.018),

              _tipCard(
                icon: Icons.restaurant,
                color: Colors.orange,
                title: 'Camina más',
                subtitle: '30 minutos por día mejora tu salud',
              ),

              SizedBox(height: height * 0.018),

              _tipCard(
                icon: Icons.nightlight_round,
                color: Colors.purple,
                title: 'Duerme mejor',
                subtitle: 'Usa lentes más ligeros por la noche',
              ),

              SizedBox(height: height * 0.025),

              // =====================================================
              // TIP OF THE DAY
              // =====================================================

              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: const Color(0xFFF3E8FF),

                  borderRadius: BorderRadius.circular(20),

                  border: Border.all(
                    color: Colors.purple.shade100,
                  ),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Text(
                      'Tip del día',

                      style: TextStyle(
                        color: Colors.purple.shade700,
                        fontWeight: FontWeight.bold,
                        fontSize: width * 0.038,
                      ),
                    ),

                    SizedBox(height: height * 0.015),

                    Text(
                      'Realizar ejercicio por la mañana puede aumentar tu energía y productividad durante todo el día.',

                      style: TextStyle(
                        color: Colors.purple.shade400,
                        fontSize: width * 0.032,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: height * 0.04),
            ],
          ),
        ),
      ),
    );
  }
}

// =====================================================
// PROFILE PAGE
// =====================================================

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;

    final width = size.width;
    final height = size.height;

    return Scaffold(

      backgroundColor: const Color(0xFFF8F8FA),

      body: Column(

        children: [

          // =====================================================
          // TOP HEADER
          // =====================================================

          Container(
            width: double.infinity,
            height: height * 0.38,

            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF9C4DFF),
                  Color(0xFFFF43B5),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),

              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),

            child: SafeArea(

              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.05,
                  vertical: height * 0.015,
                ),

                child: Column(
                  children: [

                    // =====================================================
                    // HEADER
                    // =====================================================

                    Row(
                      children: [

                        GestureDetector(

                          onTap: () {

                            Navigator.pop(context);

                          },

                          child: Container(
                            padding: const EdgeInsets.all(8),

                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              shape: BoxShape.circle,
                            ),

                            child: const Icon(
                              Icons.arrow_back_ios_new,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ),

                        SizedBox(width: width * 0.03),

                        Text(
                          'Perfil',

                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: width * 0.06,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: height * 0.03),

                    // =====================================================
                    // PROFILE IMAGE
                    // =====================================================

                    CircleAvatar(
                      radius: width * 0.11,

                      backgroundColor: Colors.white,

                      child: CircleAvatar(
                        radius: width * 0.10,

                        backgroundImage: const NetworkImage(
                          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=400',
                        ),
                      ),
                    ),

                    SizedBox(height: height * 0.02),

                    Text(
                      'Ana García',

                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: width * 0.065,
                      ),
                    ),

                    SizedBox(height: height * 0.005),

                    Text(
                      'ana.garcia@email.com',

                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: width * 0.035,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // =====================================================
          // CONTENT
          // =====================================================

          Expanded(

            child: SingleChildScrollView(

              padding: EdgeInsets.symmetric(
                horizontal: width * 0.05,
                vertical: height * 0.02,
              ),

              child: Column(

                children: [

                  Container(

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(24),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),

                    child: Column(

                      children: [

                        _profileOption(
                          icon: Icons.person_outline,
                          title: 'Información personal',
                        ),

                        _divider(),

                        _profileOption(
                          icon: Icons.notifications_none,
                          title: 'Notificaciones',
                        ),

                        _divider(),

                        _profileOption(
                          icon: Icons.lock_outline,
                          title: 'Privacidad',
                        ),

                        _divider(),

                        _profileOption(
                          icon: Icons.help_outline,
                          title: 'Ayuda y soporte',
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: height * 0.03),

                  // =====================================================
                  // LOGOUT
                  // =====================================================

                  Container(
                    width: double.infinity,

                    padding: const EdgeInsets.symmetric(
                      vertical: 18,
                    ),

                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF1F1),

                      borderRadius: BorderRadius.circular(18),
                    ),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [

                        const Icon(
                          Icons.logout,
                          color: Colors.red,
                        ),

                        SizedBox(width: width * 0.02),

                        Text(
                          'Cerrar sesión',

                          style: TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.w600,
                            fontSize: width * 0.04,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// DEVICE CARD
// =====================================================

Widget _deviceCard({
  required IconData icon,
  required Color iconBackground,
  required String title,
  required String status,
  required String details,
}) {

  return Container(

    padding: const EdgeInsets.all(16),

    decoration: BoxDecoration(
      color: Colors.white,

      borderRadius: BorderRadius.circular(18),

      border: Border.all(
        color: Colors.grey.shade300,
      ),
    ),

    child: Row(
      children: [

        // =====================================================
        // ICON
        // =====================================================

        Container(
          width: 48,
          height: 48,

          decoration: BoxDecoration(
            color: iconBackground,
            borderRadius: BorderRadius.circular(14),
          ),

          child: Icon(
            icon,
            color: Colors.white,
            size: 24,
          ),
        ),

        const SizedBox(width: 14),

        // =====================================================
        // INFO
        // =====================================================

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Text(
                title,

                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                status,

                style: const TextStyle(
                  color: Colors.green,
                  fontSize: 12,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                details,

                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),

        // =====================================================
        // SWITCH
        // =====================================================

        Switch(
          value: true,

          onChanged: (value) {},
        ),
      ],
    ),
  );
}

// =====================================================
// TIP CARD
// =====================================================

Widget _tipCard({
  required IconData icon,
  required Color color,
  required String title,
  required String subtitle,
}) {

  return Container(

    padding: const EdgeInsets.all(16),

    decoration: BoxDecoration(
      color: Colors.white,

      borderRadius: BorderRadius.circular(18),

      border: Border.all(
        color: Colors.grey.shade300,
      ),
    ),

    child: Row(
      children: [

        Container(
          padding: const EdgeInsets.all(10),

          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            shape: BoxShape.circle,
          ),

          child: Icon(
            icon,
            color: color,
            size: 20,
          ),
        ),

        const SizedBox(width: 14),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Text(
                title,

                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                subtitle,

                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),

        Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey.shade400,
        ),
      ],
    ),
  );
}

// =====================================================
// PROFILE OPTION
// =====================================================

Widget _profileOption({
  required IconData icon,
  required String title,
}) {

  return Padding(
    padding: const EdgeInsets.symmetric(
      horizontal: 18,
      vertical: 20,
    ),

    child: Row(
      children: [

        Container(
          padding: const EdgeInsets.all(10),

          decoration: BoxDecoration(
            color: Colors.purple.withOpacity(0.08),
            shape: BoxShape.circle,
          ),

          child: Icon(
            icon,
            color: Colors.black87,
            size: 22,
          ),
        ),

        const SizedBox(width: 16),

        Expanded(
          child: Text(
            title,

            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey.shade400,
        ),
      ],
    ),
  );
}

// =====================================================
// DIVIDER
// =====================================================

Widget _divider() {

  return Divider(
    height: 1,
    color: Colors.grey.shade200,
  );
}

//
// =====================================================
// TAB BUTTON
// =====================================================

Widget _activityTab({
  required String title,
  required bool selected,
}) {

  return Container(

    padding: const EdgeInsets.symmetric(
      vertical: 10,
    ),

    decoration: BoxDecoration(
      color: selected
          ? Colors.white
          : Colors.transparent,

      borderRadius: BorderRadius.circular(12),
    ),

    child: Text(
      title,

      textAlign: TextAlign.center,

      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,

        color: selected
            ? Colors.black
            : Colors.grey,
      ),
    ),
  );
}

//
// =====================================================
// DAY BAR
// =====================================================

Widget _dayBar({
  required double height,
  required bool active,
  required String label,
}) {

  return Column(
    children: [

      Container(
        width: 16,
        height: height,

        decoration: BoxDecoration(
          color: active
              ? const Color(0xFF00C853)
              : Colors.grey.shade300,

          borderRadius: BorderRadius.circular(12),
        ),
      ),

      const SizedBox(height: 8),

      Text(
        label,

        style: TextStyle(
          fontSize: 11,

          color: active
              ? const Color(0xFF00C853)
              : Colors.grey,
        ),
      ),
    ],
  );
}

//
// =====================================================
// ACTIVITY INFO CARD
// =====================================================

Widget _activityInfoCard({
  required IconData icon,
  required Color color,
  required String title,
  required String value,
  required String unit,
}) {

  return Container(

    padding: const EdgeInsets.all(18),

    decoration: BoxDecoration(
      color: Colors.white,

      borderRadius: BorderRadius.circular(20),

      border: Border.all(
        color: Colors.grey.shade300,
      ),
    ),

    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        Container(
          padding: const EdgeInsets.all(8),

          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            shape: BoxShape.circle,
          ),

          child: Icon(
            icon,
            color: color,
            size: 18,
          ),
        ),

        const SizedBox(height: 16),

        Text(
          title,

          style: const TextStyle(
            fontSize: 12,
            color: Colors.black54,
          ),
        ),

        const SizedBox(height: 10),

        RichText(
          text: TextSpan(
            children: [

              TextSpan(
                text: value,

                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              TextSpan(
                text: ' $unit',

                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

// =====================================================
// HEALTH CARD
// =====================================================

Widget _healthCard({
  required String title,
  required String value,
  required String unit,
  required IconData icon,
  required Color color,
}) {

  return Container(

    padding: const EdgeInsets.all(18),

    decoration: BoxDecoration(
      color: Colors.white,

      borderRadius: BorderRadius.circular(22),

      border: Border.all(
        color: Colors.grey.shade300,
      ),
    ),

    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [

            Text(
              title,

              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
              ),
            ),

            Icon(
              icon,
              color: color,
              size: 18,
            ),
          ],
        ),

        const SizedBox(height: 20),

        RichText(
          text: TextSpan(
            children: [

              TextSpan(
                text: value,

                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              TextSpan(
                text: ' $unit',

                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 30),

        Container(
          height: 60,

          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                color.withOpacity(0.2),
                Colors.transparent,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ],
    ),
  );
}

// =====================================================
// STAT CARD
// =====================================================

Widget _statCard({
  required IconData icon,
  required Color iconColor,
  required String title,
  required String value,
}) {

  return Container(

    padding: const EdgeInsets.all(16),

    decoration: BoxDecoration(
      color: Colors.white,

      borderRadius: BorderRadius.circular(18),

      border: Border.all(
        color: Colors.grey.shade300,
      ),
    ),

    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        Container(
          padding: const EdgeInsets.all(8),

          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.12),
            shape: BoxShape.circle,
          ),

          child: Icon(
            icon,
            color: iconColor,
            size: 18,
          ),
        ),

        const SizedBox(height: 10),

        Text(
          title,

          style: const TextStyle(
            fontSize: 12,
            color: Colors.black54,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          value,

          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    ),
  );
}