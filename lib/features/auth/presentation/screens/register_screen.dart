// ======================================================
// REGISTER SCREEN
// Diseño basado EXACTAMENTE en tu mockup de Figma
// ======================================================

import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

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

            padding: EdgeInsets.symmetric(
              horizontal: width * 0.07,
              vertical: height * 0.02,
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                // ======================================================
                // BACK BUTTON
                // ======================================================

                GestureDetector(

                  onTap: () {

                    Navigator.pop(context);

                  },

                  child: Row(
                    children: [

                      const Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.white,
                        size: 16,
                      ),

                      SizedBox(width: width * 0.01),

                      Text(
                        'Volver',

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: width * 0.032,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: height * 0.05),

                // ======================================================
                // LOGO + TITLE
                // ======================================================

                Center(
                  child: Column(
                    children: [

                      Container(
                        padding: EdgeInsets.all(width * 0.045),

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

                      SizedBox(height: height * 0.025),

                      Text(
                        'Crear cuenta',

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: width * 0.075,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: height * 0.008),

                      Text(
                        'Únete a HealthSync hoy',

                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: width * 0.034,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: height * 0.045),

                // ======================================================
                // NOMBRE
                // ======================================================

                _buildLabel(
                  'Nombre completo',
                  width,
                ),

                SizedBox(height: height * 0.008),

                _buildInput(
                  hint: 'Ana García',
                ),

                SizedBox(height: height * 0.02),

                // ======================================================
                // EMAIL
                // ======================================================

                _buildLabel(
                  'Correo electrónico',
                  width,
                ),

                SizedBox(height: height * 0.008),

                _buildInput(
                  hint: 'ana@ejemplo.com',
                ),

                SizedBox(height: height * 0.02),

                // ======================================================
                // PASSWORD
                // ======================================================

                _buildLabel(
                  'Contraseña',
                  width,
                ),

                SizedBox(height: height * 0.008),

                _buildInput(
                  hint: '••••••••',
                  isPassword: true,
                ),

                SizedBox(height: height * 0.02),

                // ======================================================
                // CONFIRM PASSWORD
                // ======================================================

                _buildLabel(
                  'Confirmar contraseña',
                  width,
                ),

                SizedBox(height: height * 0.008),

                _buildInput(
                  hint: '••••••••',
                  isPassword: true,
                ),

                SizedBox(height: height * 0.04),

                // ======================================================
                // REGISTER BUTTON
                // ======================================================

                SizedBox(
                  width: double.infinity,
                  height: height * 0.07,

                  child: ElevatedButton(

                    onPressed: () {

                      // ======================================================
                      // IR AL DASHBOARD
                      // ======================================================

                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        '/app',
                            (route) => false,
                      );
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.purple,

                      elevation: 4,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),

                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    child: const Text(
                      'Crear cuenta',
                    ),
                  ),
                ),

                SizedBox(height: height * 0.03),

                // ======================================================
                // LOGIN LINK
                // ======================================================

                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [

                      Text(
                        '¿Ya tienes cuenta? ',

                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: width * 0.032,
                        ),
                      ),

                      GestureDetector(

                        onTap: () {

                          // ======================================================
                          // VOLVER AL LOGIN
                          // ======================================================

                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            '/',
                                (route) => false,
                          );
                        },

                        child: Text(
                          'Inicia sesión',

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: width * 0.032,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.white,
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
        ),
      ),
    );
  }

  // ======================================================
  // LABEL
  // ======================================================

  Widget _buildLabel(
      String text,
      double width,
      ) {

    return Text(
      text,

      style: TextStyle(
        color: Colors.white,
        fontSize: width * 0.031,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  // ======================================================
  // INPUT
  // ======================================================

  Widget _buildInput({
    required String hint,
    bool isPassword = false,
  }) {

    return TextField(

      obscureText: isPassword,

      style: const TextStyle(
        color: Colors.black87,
        fontSize: 14,
      ),

      decoration: InputDecoration(

        hintText: hint,

        hintStyle: TextStyle(
          color: Colors.grey.shade500,
          fontSize: 13,
        ),

        filled: true,
        fillColor: Colors.white.withOpacity(0.92),

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),

          borderSide: const BorderSide(
            color: Colors.white,
            width: 1.5,
          ),
        ),
      ),
    );
  }
}