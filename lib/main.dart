import 'package:flutter/material.dart';

// Importamos los colores que definimos anteriormente
import '../core/constants/colors.dart';

// Importamos las pantallas (Asegúrate de haber creado estos archivos en lib/screens/)
import '../screens/onboarding_screen.dart';
import '../screens/home_screen.dart';
import '../screens/details_screen.dart';
import '../screens/cart_screen.dart';

void main() {
  runApp(const FoodDeliveryApp());
}

class FoodDeliveryApp extends StatelessWidget {
  const FoodDeliveryApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food Delivery App',
      debugShowCheckedModeBanner: false, // Oculta la etiqueta de "DEBUG"
      
      // 1. Configuración del Tema Global
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.primary,
        // Si usas Google Fonts, descomenta la siguiente línea:
        // fontFamily: GoogleFonts.poppins().fontFamily,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0, // AppBars sin sombra para un diseño limpio
          iconTheme: IconThemeData(color: AppColors.secondary),
        ),
      ),

      // 2. Definición de la pantalla inicial
      initialRoute: '/onboarding',

      // 3. Mapa de Rutas (Navegación)
      routes: {
        '/onboarding': (context) => const OnboardingScreen(),
        '/home': (context) => HomeScreen(),
        '/cart': (context) => const CartScreen(),
      },
    );
  }
}