import 'package:flutter/material.dart';
import '../constants/colors.dart';

class FoodCard extends StatelessWidget {
  final String name;
  final String description;
  final String price;
  final String imagePath; // Cambiamos IconData por String para la ruta

  const FoodCard({
    Key? key,
    required this.name,
    required this.description,
    required this.price,
    required this.imagePath, // Actualizamos el constructor
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      // ... (mismo estilo de Container, bordes y sombras) ...
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 5))
        ],
      ),
      child: Row(
        children: [
          // Reemplazamos CircleAvatar+Icon por la Imagen
          Container(
            height: 80,
            width: 80,
            decoration: BoxDecoration(
              // Si tu imagen tiene fondo transparente, puedes dejar el color
              color: Colors.orange.shade100, 
              borderRadius: BorderRadius.circular(20),
            ),
            // AQUÍ ESTÁ LA MAGIA: Usamos Image.asset
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                imagePath, // Usamos la ruta que recibe el widget
                fit: BoxFit.cover, // Para que llene el contenedor
                // Esto muestra un ícono de error si la imagen no carga
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 40, color: Colors.grey),
              ),
            ),
          ),
          const SizedBox(width: 15),
          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(description, style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
                const SizedBox(height: 10),
                Text("\$$price", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              ],
            ),
          ),
          const Icon(Icons.favorite, color: AppColors.primary),
        ],
      ),
    );
  }
}