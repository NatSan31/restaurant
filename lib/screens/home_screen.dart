import 'package:flutter/material.dart';
import '../core/constants/colors.dart';
import '../core/widgets/food_card.dart'; // Importamos tu widget de tarjeta
import 'details_screen.dart'; // <-- IMPORTAMOS LA PANTALLA DE DETALLES

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.menu, color: AppColors.secondary),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            // Campanita con el punto de notificación
            child: Stack(
              alignment: Alignment.topRight,
              children: [
                const Icon(Icons.notifications_none, color: AppColors.secondary, size: 28),
                Container(
                  margin: const EdgeInsets.only(top: 2, right: 2),
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                )
              ],
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Order Delicious Meal!",
              style: TextStyle(
                fontSize: 26, 
                fontWeight: FontWeight.bold, 
                color: AppColors.secondary
              ),
            ),
            const SizedBox(height: 20),
            
            // Fila: Barra de búsqueda + Botón de filtros
            Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 5))],
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText: "Restaurants, Foods...",
                        prefixIcon: Icon(Icons.search, color: AppColors.textGrey),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 15),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                // Botón negro de filtros
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: AppColors.secondary,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Icon(Icons.tune, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 30),
            
            // Sección: Explore Categories
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("Explore Categories", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Icon(Icons.more_horiz, color: AppColors.textGrey),
              ],
            ),
            const SizedBox(height: 15),
            
            // Lista Horizontal de Categorías
            SizedBox(
              height: 110,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildCategoryItem("Burger", Icons.fastfood, true),
                  _buildCategoryItem("Hot Dogs", Icons.lunch_dining, false),
                  _buildCategoryItem("Kebab", Icons.kebab_dining, false),
                  _buildCategoryItem("Ice-cream", Icons.icecream, false),
                ],
              ),
            ),
            const SizedBox(height: 30),
            
            // Sección: Featured Food
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("Featured Food", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Icon(Icons.more_horiz, color: AppColors.textGrey),
              ],
            ),
            const SizedBox(height: 15),
            
            // --- 1. TARJETA DE LA PIZZA ---
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DetailsScreen(
                      title: "Melting Cheese",
                      subtitle: "Hot italian pizza",
                      price: 10.00,
                      imagePath: "assets/images/cheesse.jpg",
                      calories: "88 Calories",
                    ),
                  ),
                );
              },
              child: const FoodCard(
                name: "Melting Cheese",
                description: "Hot italian pizza",
                price: "10.00", 
                imagePath: "assets/images/cheesse.jpg", 
              ),
            ),
            const SizedBox(height: 15),
            
            // --- 2. TARJETA DE LA HAMBURGUESA ---
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DetailsScreen(
                      title: "Mexican Burger",
                      subtitle: "Included extra cheese",
                      price: 16.00,
                      imagePath: "assets/images/burger.jpg",
                      calories: "120 Calories", 
                    ),
                  ),
                );
              },
              child: const FoodCard(
                name: "Mexican Burger",
                description: "Included extra cheese",
                price: "16.00",
                imagePath: "assets/images/burger.jpg", 
              ),
            ),
            const SizedBox(height: 15),

            // --- 3. TARJETA DEL STEAK ---
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DetailsScreen(
                      title: "Steak",
                      subtitle: "Beef Steak",
                      price: 20.00,
                      imagePath: "assets/images/steak.webp",
                      calories: "250 Calories", 
                    ),
                  ),
                );
              },
              child: const FoodCard(
                name: "Steak",
                description: "Beef Steak",
                price: "20.00",
                imagePath: "assets/images/steak.webp", 
              ),
            ),
          ],
        ),
      ),
      // Botón flotante para ir al carrito
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () => Navigator.pushNamed(context, '/cart'),
        child: const Icon(Icons.shopping_bag_outlined, color: Colors.black),
      ),
    );
  }

  // Widget para las categorías
  Widget _buildCategoryItem(String title, IconData icon, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 20),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : Colors.white,
              shape: BoxShape.circle,
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
            ),
            child: Icon(icon, size: 30, color: isSelected ? Colors.white : AppColors.secondary),
          ),
          const SizedBox(height: 10),
          Text(
            title, 
            style: TextStyle(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? AppColors.secondary : AppColors.textGrey,
            ),
          ),
        ],
      ),
    );
  }
}