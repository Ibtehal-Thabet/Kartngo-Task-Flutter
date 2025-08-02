// import 'package:flutter/material.dart';
//
// class MealCard extends StatefulWidget {
//   @override
//   _MealCardState createState() => _MealCardState();
// }
//
// class _MealCardState extends State<MealCard> {
//   int quantity = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 4,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // Burger Image with Logo
//             Stack(
//               alignment: Alignment.topRight,
//               children: [
//                 CircleAvatar(
//                   radius: 60,
//                   backgroundColor: Colors.orange.shade100,
//                   child: Image.asset(
//                     'assets/classic_burger.png', // Replace with your burger image
//                     width: 90,
//                     fit: BoxFit.contain,
//                   ),
//                 ),
//                 Positioned(
//                   top: 0,
//                   right: 0,
//                   child: CircleAvatar(
//                     radius: 20,
//                     backgroundColor: Colors.white,
//                     child: Image.asset(
//                       'assets/burger_king_logo.png', // Replace with your logo image
//                       width: 30,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//
//             const SizedBox(height: 8),
//
//             // Title
//             const Text(
//               "Steakhouse",
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//
//             const SizedBox(height: 6),
//
//             // Price and Quantity Row
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 // Price
//                 const Text(
//                   "30.43 S",
//                   style: TextStyle(
//                     fontSize: 16,
//                     color: Colors.grey,
//                   ),
//                 ),
//
//                 // Quantity Selector
//                 Container(
//                   decoration: BoxDecoration(
//                     color: Colors.blue.shade50,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Row(
//                     children: [
//                       IconButton(
//                         icon: const Icon(Icons.remove),
//                         onPressed: () {
//                           setState(() {
//                             if (quantity > 0) quantity--;
//                           });
//                         },
//                       ),
//                       Text(
//                         '$quantity',
//                         style: const TextStyle(fontSize: 16),
//                       ),
//                       IconButton(
//                         icon: const Icon(Icons.add),
//                         onPressed: () {
//                           setState(() {
//                             quantity++;
//                           });
//                         },
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

import '../models/meal.dart';

class MealCard extends StatelessWidget {
  final Meal meal;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  const MealCard({
    Key? key,
    required this.meal,
    required this.onAdd,
    required this.onRemove,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.topRight,
              children: [
                CircleAvatar(
                  radius: 90,
                  backgroundColor: Colors.orange.shade200,
                  child: CircleAvatar(
                    radius: 87,
                    backgroundImage: AssetImage(
                      meal.mealImage,
                    ),
                    backgroundColor: Colors.white,
                  ),
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.orange.shade200,
                    child: CircleAvatar(
                        radius: 23,
                        backgroundImage:
                            AssetImage('assets/burger_king_logo.png'),
                        backgroundColor: Colors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              meal.mealTitle,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              textAlign: TextAlign.start,
            ),
            const SizedBox(height: 6),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text(
                "${meal.mealPrice.toStringAsFixed(2)} SAR",
                style: const TextStyle(fontSize: 20, color: Colors.lightBlue),
              ),
              // const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove, size: 18),
                      onPressed: onRemove,
                    ),
                    Text(meal.mealQuantity.toString(),
                        style: const TextStyle(fontSize: 20)),
                    IconButton(
                      icon: const Icon(Icons.add, size: 18),
                      onPressed: onAdd,
                    ),
                  ],
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }
}
