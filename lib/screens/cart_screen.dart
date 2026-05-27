import 'package:flutter/material.dart';
import '../core/constants/colors.dart';
import '../models/cart_item.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  
  final double shippingCost = 10.00;

  // 3. Funciones Matemáticas Dinámicas (Ahora usan globalglobalCartItems)
  double get subtotal {
    double tempSubtotal = 0;
    for (var item in globalCartItems) {
      tempSubtotal += (item.price * item.quantity);
    }
    return tempSubtotal;
  }

  double get total {
    if (globalCartItems.isEmpty) return 0;
    return subtotal + shippingCost;
  }

  // 4. Funciones de Interacción
  void toggleDelete(String id) {
    setState(() {
      for (var item in globalCartItems) {
        if (item.id == id) {
          item.showDelete = !item.showDelete;
        } else {
          item.showDelete = false;
        }
      }
    });
  }

  void removeItem(String id) {
    setState(() {
      globalCartItems.removeWhere((item) => item.id == id);
    });
  }

  void updateQuantity(String id, bool increment) {
    setState(() {
      var item = globalCartItems.firstWhere((element) => element.id == id);
      if (increment) {
        item.quantity++;
      } else {
        if (item.quantity > 1) item.quantity--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text("My Cart", style: TextStyle(color: AppColors.secondary, fontWeight: FontWeight.bold)),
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
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)]),
              child: const Icon(Icons.more_vert, color: Colors.black),
            ),
          )
        ],
      ),

      // Lista de Productos (ahora se genera automáticamente desde la lista)
      body: globalCartItems.isEmpty 
        ? const Center(child: Text("Your cart is empty 🛒", style: TextStyle(fontSize: 18, color: AppColors.textGrey)))
        : ListView.builder(
            padding: const EdgeInsets.only(top: 20, left: 20, right: 20, bottom: 320),
            itemCount: globalCartItems.length,
            itemBuilder: (context, index) {
              final item = globalCartItems[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 15),
                child: _buildCartItem(item),
              );
            },
          ),

      // Panel Inferior Dinámico
      bottomSheet: Container(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
        decoration: const BoxDecoration(
          color: AppColors.secondary,
          borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(10))),
            const SizedBox(height: 30),
            
            // Textos calculados automáticamente
            _buildCostRow("Shipping cost", "\$${shippingCost.toStringAsFixed(2)}", isTotal: false),
            const SizedBox(height: 15),
            _buildCostRow("Subtotal", "\$${subtotal.toStringAsFixed(2)}", isTotal: false),
            const SizedBox(height: 15),
            const Divider(color: Colors.white24, thickness: 1),
            const SizedBox(height: 15),
            _buildCostRow("Total", "\$${total.toStringAsFixed(2)}", isTotal: true),
            const SizedBox(height: 25),
            
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 15),
              decoration: BoxDecoration(border: Border.all(color: Colors.white38, width: 1.5), borderRadius: BorderRadius.circular(15)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.check_circle_outline, color: Colors.white54, size: 20),
                  SizedBox(width: 10),
                  Text("Add promo code", style: TextStyle(color: Colors.white54, fontSize: 14)),
                ],
              ),
            ),
            const SizedBox(height: 25),
            
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: const Text("Checkout", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildCartItem(CartItemModel item) {
    return GestureDetector(
      // Al tocar la tarjeta, se muestra u oculta el botón de eliminar
      onTap: () => toggleDelete(item.id),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 5))],
              ),
              child: Row(
                children: [
                  Container(
                    height: 70, width: 70,
                    decoration: BoxDecoration(color: Colors.orange.shade50, borderRadius: BorderRadius.circular(15)),
                    child: Image.asset(
                      item.imagePath,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.fastfood, color: Colors.orange),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 5),
                        Row(
                          children: [
                            const Icon(Icons.local_fire_department, color: Colors.deepOrange, size: 16),
                            const SizedBox(width: 4),
                            Text(item.calories, style: const TextStyle(color: Colors.orange, fontSize: 12)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        
                        // Flechitas de cantidad funcionales
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () => updateQuantity(item.id, false),
                              child: const Icon(Icons.play_arrow, color: Colors.black, size: 20, textDirection: TextDirection.rtl),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              child: Text(item.quantity.toString().padLeft(2, '0'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            ),
                            GestureDetector(
                              onTap: () => updateQuantity(item.id, true),
                              child: const Icon(Icons.play_arrow, color: AppColors.primary, size: 20),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
                        child: const Icon(Icons.favorite, color: Colors.black, size: 16),
                      ),
                      const SizedBox(height: 25),
                      // Precio calculado dinámico de esa fila (precio * cantidad)
                      Text("\$${(item.price * item.quantity).toStringAsFixed(2)}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ],
                  )
                ],
              ),
            ),
          ),
          
          // Botón Eliminar que aparece dinámicamente
          if (item.showDelete) ...[
            const SizedBox(width: 15),
            GestureDetector(
              onTap: () => removeItem(item.id),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(15)),
                child: const Icon(Icons.close, color: Colors.white),
              ),
            ),
          ]
        ],
      ),
    );
  }

  Widget _buildCostRow(String label, String amount, {required bool isTotal}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: isTotal ? Colors.white : Colors.white70, fontSize: isTotal ? 18 : 14, fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
        Text(amount, style: TextStyle(color: isTotal ? AppColors.primary : Colors.white70, fontSize: isTotal ? 18 : 14, fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
      ],
    );
  }
}