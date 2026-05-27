import '../models/cart_item.dart';
import 'package:flutter/material.dart';
import '../core/constants/colors.dart';

class DetailsScreen extends StatefulWidget {
  // 1. CREAMOS LAS VARIABLES QUE VA A RECIBIR ESTA PANTALLA
  final String title;
  final String subtitle;
  final double price;
  final String imagePath;
  final String calories;

  // 2. LAS PEDIMOS COMO REQUISITO AL ABRIR LA PANTALLA
  const DetailsScreen({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.imagePath,
    required this.calories,
  }) : super(key: key);

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  int quantity = 1;

  void _increment() {
    setState(() => quantity++);
  }

  void _decrement() {
    setState(() {
      if (quantity > 1) quantity--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 20, top: 8, bottom: 8),
          child: InkWell(
            onTap: () => Navigator.pop(context),
            child: Container(
              decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 18),
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20, top: 8, bottom: 8),
            child: Container(
              width: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
              ),
              child: const Icon(Icons.more_vert, color: Colors.black),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),
            Center(
              child: Container(
                height: 250,
                width: 250,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 20, offset: Offset(0, 15))]
                ),
                // USAMOS LA IMAGEN DINÁMICA AQUÍ
                child: Image.asset(
                  widget.imagePath, 
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.fastfood, size: 150, color: Colors.orange),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle)),
                const SizedBox(width: 5),
                Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle)),
                const SizedBox(width: 5),
                Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle)),
              ],
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // USAMOS EL TÍTULO DINÁMICO AQUÍ
                          Text(widget.title, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.secondary)),
                          const SizedBox(height: 5),
                          // USAMOS EL SUBTÍTULO DINÁMICO AQUÍ
                          Text(widget.subtitle, style: const TextStyle(color: AppColors.textGrey, fontSize: 16)),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                        decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(15)),
                        // USAMOS EL PRECIO DINÁMICO AQUÍ
                        child: Text("\$ ${widget.price.toStringAsFixed(2)}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      )
                    ],
                  ),
                  const SizedBox(height: 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildStatItem(Icons.star, Colors.orange, "4.3k Reviews", AppColors.secondary),
                      // USAMOS LAS CALORÍAS DINÁMICAS AQUÍ
                      _buildStatItem(Icons.local_fire_department, Colors.deepOrange, widget.calories, Colors.orange.shade700),
                      _buildStatItem(Icons.timer_outlined, Colors.deepOrange, "20 Minutes", AppColors.secondary),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text("Ingredients", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.secondary)),
                      Icon(Icons.more_horiz, color: AppColors.secondary),
                    ],
                  ),
                  const SizedBox(height: 15),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildIngredientItem("Garlic", Icons.spa, false),
                        _buildIngredientItem("Beef", Icons.set_meal, true), 
                        _buildIngredientItem("Onion", Icons.lens, false),
                        _buildIngredientItem("Cheese", Icons.cookie, false),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 100,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(topLeft: Radius.circular(35), topRight: Radius.circular(35)),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(0, -5))],
        ),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(30)),
              padding: const EdgeInsets.all(5),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: _decrement,
                    child: Container(padding: const EdgeInsets.all(12), decoration: const BoxDecoration(color: Colors.black, shape: BoxShape.circle), child: const Icon(Icons.remove, color: Colors.white, size: 20)),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Text(quantity.toString().padLeft(2, '0'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                  GestureDetector(
                    onTap: _increment,
                    child: Container(padding: const EdgeInsets.all(12), decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle), child: const Icon(Icons.add, color: Colors.black, size: 20)),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.secondary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  padding: const EdgeInsets.symmetric(vertical: 15)
                ),
                onPressed: () {
                  // USAMOS widget.title PARA BUSCAR Y AGREGAR AL CARRITO
                  final existingItemIndex = globalCartItems.indexWhere((item) => item.title == widget.title);
                  
                  if (existingItemIndex >= 0) {
                    globalCartItems[existingItemIndex].quantity += quantity; 
                  } else {
                    globalCartItems.add(
                      CartItemModel(
                        id: DateTime.now().toString(), 
                        title: widget.title,         // DINÁMICO
                        calories: widget.calories,   // DINÁMICO
                        price: widget.price,         // DINÁMICO
                        quantity: quantity, 
                        imagePath: widget.imagePath, // DINÁMICO
                      )
                    );
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Added to cart! 🛒"), backgroundColor: Colors.green, duration: Duration(seconds: 2)),
                  );
                },
                child: const Text("Order Now", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(IconData icon, Color iconColor, String text, Color textColor) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 20),
        const SizedBox(width: 5),
        Text(text, style: TextStyle(color: textColor, fontWeight: FontWeight.w600, fontSize: 13)),
      ],
    );
  }

  Widget _buildIngredientItem(String name, IconData icon, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 15),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(color: isSelected ? AppColors.primary : Colors.white, borderRadius: BorderRadius.circular(40), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 5))]),
      child: Column(
        children: [
          Container(padding: const EdgeInsets.all(12), decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle), child: Icon(icon, color: Colors.redAccent, size: 24)),
          const SizedBox(height: 10),
          Text(name, style: TextStyle(fontWeight: FontWeight.bold, color: isSelected ? Colors.black : AppColors.secondary)),
        ],
      ),
    );
  }
}