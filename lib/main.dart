import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// IMPORTA TUS PANTALLAS
// Ajusta las rutas según tu proyecto
import 'features/auth/presentation/screens/login_screen.dart';
import 'features/auth/presentation/screens/dashboard_screen.dart';
import 'features/auth/presentation/screens/register_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const HealthSyncApp());
}

class HealthSyncApp extends StatelessWidget {
  const HealthSyncApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'HealthSync',

      theme: ThemeData(
        useMaterial3: true,

        scaffoldBackgroundColor: Colors.white,

        fontFamily: 'Roboto',

        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7B61FF),
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
        ),
      ),

      // =========================
      // ROUTES
      // =========================

      routes: {

        // LOGIN / WELCOME

        '/': (context) => const WelcomeScreen(),

        // DASHBOARD

        '/app': (context) => const DashboardScreen(),

        // REGISTER

        '/register': (context) => const RegisterScreen(),
      },

      initialRoute: '/',
    );
  }
}

// ======================================================
// WELCOME SCREEN
// ======================================================

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;

    final width = size.width;
    final height = size.height;

    return Scaffold(

      resizeToAvoidBottomInset: true,

      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF5B7FFF),
              Color(0xFF9C4DFF),
              Color(0xFFFF43B5),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(

          child: SingleChildScrollView(

            child: ConstrainedBox(

              constraints: BoxConstraints(
                minHeight: height,
              ),

              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.07,
                  vertical: height * 0.03,
                ),

                child: Column(

                  // IMPORTANTE
                  // ESTO HACE QUE LOS BOTONES APAREZCAN

                  mainAxisAlignment: MainAxisAlignment.start,

                  children: [

                    SizedBox(height: height * 0.12),

                    // =========================
                    // LOGO
                    // =========================

                    _buildLogo(width),

                    SizedBox(height: height * 0.05),

                    // =========================
                    // BUTTONS
                    // =========================

                    _buildButtons(context, height),

                    SizedBox(height: height * 0.04),

                    // =========================
                    // SOCIAL LOGIN
                    // =========================

                    _buildSocialSection(width),

                    SizedBox(height: height * 0.05),

                    // =========================
                    // TERMS
                    // =========================

                    _buildTerms(width),

                    SizedBox(height: height * 0.03),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ======================================================
  // LOGO
  // ======================================================

  Widget _buildLogo(double width) {

    return Column(
      children: [

        Container(
          padding: EdgeInsets.all(width * 0.05),

          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.18),
            borderRadius: BorderRadius.circular(22),
          ),

          child: Icon(
            Icons.favorite,
            color: Colors.white,
            size: width * 0.11,
          ),
        ),

        SizedBox(height: width * 0.05),

        Text(
          'HealthSync',

          style: TextStyle(
            fontSize: width * 0.095,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: -1,
          ),
        ),

        SizedBox(height: width * 0.025),

        Text(
          'Tu salud sincronizada.\nSiempre contigo.',

          textAlign: TextAlign.center,

          style: TextStyle(
            color: Colors.white70,
            fontSize: width * 0.04,
            height: 1.4,
          ),
        ),
      ],
    );
  }

  // ======================================================
  // BUTTONS
  // ======================================================

  Widget _buildButtons(
      BuildContext context,
      double height,
      ) {

    return Column(
      children: [

        // =========================
        // LOGIN BUTTON
        // =========================

        SizedBox(
          width: double.infinity,
          height: height * 0.07,

          child: ElevatedButton(

            onPressed: () {

              // IR AL DASHBOARD

              Navigator.pushNamed(
                context,
                '/app',
              );
            },

            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.purple,

              elevation: 4,

              padding: EdgeInsets.zero,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),

              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),

            child: const Text(
              'Iniciar sesión',
            ),
          ),
        ),

        SizedBox(height: height * 0.02),

        // =========================
        // REGISTER BUTTON
        // =========================

        SizedBox(
          width: double.infinity,
          height: height * 0.07,

          child: OutlinedButton(

            onPressed: () {

              // IR A REGISTER

              Navigator.pushNamed(
                context,
                '/register',
              );
            },

            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,

              side: const BorderSide(
                color: Colors.white70,
                width: 1.2,
              ),

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),

              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),

            child: const Text(
              'Crear cuenta',
            ),
          ),
        ),
      ],
    );
  }

  // ======================================================
  // SOCIAL LOGIN
  // ======================================================

  Widget _buildSocialSection(double width) {

    return Column(
      children: [

        Text(
          'o continúa con',

          style: TextStyle(
            color: Colors.white70,
            fontSize: width * 0.035,
          ),
        ),

        SizedBox(height: width * 0.06),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            // GOOGLE

            _socialButton(
              FontAwesomeIcons.google,
              width,
                  () {

                debugPrint('Google Login');

              },
            ),

            SizedBox(width: width * 0.05),

            // FACEBOOK

            _socialButton(
              FontAwesomeIcons.facebookF,
              width,
                  () {

                debugPrint('Facebook Login');

              },
            ),

            SizedBox(width: width * 0.05),

            // APPLE

            _socialButton(
              FontAwesomeIcons.apple,
              width,
                  () {

                debugPrint('Apple Login');

              },
            ),
          ],
        ),
      ],
    );
  }

  // ======================================================
  // SOCIAL BUTTON
  // ======================================================

  Widget _socialButton(
      IconData icon,
      double width,
      VoidCallback onTap,
      ) {

    return GestureDetector(

      onTap: onTap,

      child: Container(
        width: width * 0.14,
        height: width * 0.14,

        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),

        child: Icon(
          icon,
          color: Colors.black87,
          size: width * 0.05,
        ),
      ),
    );
  }

  // ======================================================
  // TERMS
  // ======================================================

  Widget _buildTerms(double width) {

    return Text(
      'Al continuar aceptas nuestros\nTérminos y Política de privacidad',

      textAlign: TextAlign.center,

      style: TextStyle(
        color: Colors.white60,
        fontSize: width * 0.03,
        height: 1.5,
      ),
    );
  }
}

/*import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
*/