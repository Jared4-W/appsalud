import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // =========================
    // DEVICE SIZE
    // =========================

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
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [

                    SizedBox(height: height * 0.03),

                    // =========================
                    // LOGO
                    // =========================

                    _buildLogo(width),

                    SizedBox(height: height * 0.035),

                    // =========================
                    // BUTTONS
                    // =========================

                    _buildButtons(context, height),

                    SizedBox(height: height * 0.025),

                    // =========================
                    // SOCIAL LOGIN
                    // =========================

                    _buildSocialSection(width),

                    SizedBox(height: height * 0.04),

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

  // =========================
  // LOGO SECTION
  // =========================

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
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  // =========================
  // BUTTONS
  // =========================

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

              // NAVIGATE TO DASHBOARD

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

              // NAVIGATE TO REGISTER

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

  // =========================
  // SOCIAL SECTION
  // =========================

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

                // TODO:
                // Google Login

              },
            ),

            SizedBox(width: width * 0.05),

            // FACEBOOK

            _socialButton(
              FontAwesomeIcons.facebookF,
              width,
                  () {

                // TODO:
                // Facebook Login

              },
            ),

            SizedBox(width: width * 0.05),

            // APPLE

            _socialButton(
              FontAwesomeIcons.apple,
              width,
                  () {

                // TODO:
                // Apple Login

              },
            ),
          ],
        ),
      ],
    );
  }

  // =========================
  // SOCIAL BUTTON
  // =========================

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

  // =========================
  // TERMS
  // =========================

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