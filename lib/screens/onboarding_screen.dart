import 'package:flutter/material.dart';
import '../core/constants/colors.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Reemplazamos el ícono gigante por la imagen del chef
          Expanded(
            flex: 6,
            child: Container(
              width: double.infinity,
              // Ajustamos padding para que la imagen se vea bien
              padding: const EdgeInsets.only(top: 50, left: 20, right: 20),
              child: Image.asset(
                'assets/images/chef.jpg', // Asegúrate de tener este archivo
                fit: BoxFit.contain, // Mantiene proporción
              ),
            ),
          ),
          
          // Contenedor negro de abajo (mismo código) ...
          Expanded(
            flex: 5,
            child: Container(
              // ... (mismo estilo y textos) ...
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
              decoration: const BoxDecoration(
                color: AppColors.secondary,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(40), topRight: Radius.circular(40)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  const Text("Quick Delivery at\nYour Doorstep", textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold, height: 1.2)),
                  const Text("Home delivery and online reservation\nsystem for restaurants and cafe", textAlign: TextAlign.center, style: TextStyle(color: AppColors.textGrey, fontSize: 14)),
                  ElevatedButton(
                    onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, minimumSize: const Size(double.infinity, 55), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                    child: const Text("Let's Get Started", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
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