// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:my_shop_v2/data/models/item_variation.dart';
// // import 'package:my_shop_v1/models/inventory.dart';
// // import 'package:my_shop_v1/models/item_variation.dart';
// // import 'package:my_shop_v1/providers/inventory_provider.dart';
// // import 'package:my_shop_v1/providers/item_variation_provider.dart';
// import 'package:my_shop_v2/theme/app_theme.dart';
// import 'package:my_shop_v2/view_models/select_inventroy_viewmodel.dart';
// import 'package:my_shop_v2/views/widgets/add_new_item_dialog.dart';
// import 'package:my_shop_v2/views/widgets/app_bar.dart';
// import 'package:my_shop_v2/views/widgets/app_grid.dart';
// import 'package:my_shop_v2/views/widgets/app_seacher_field.dart';
// import 'package:my_shop_v2/views/widgets/product_card.dart';
// import 'package:my_shop_v2/views/widgets/tap_product_options.dart';
// // import 'package:my_shop_v1/widgets/add_new_item_dialoag.dart';
// // import 'package:my_shop_v1/widgets/inventory_add_product_dialog.dart';
// // import 'package:my_shop_v1/widgets/select_inventory_card.dart';
// import 'package:provider/provider.dart';


// // --- InventorySelectProductScreen Widget ---
// class SelectInventoryScreen extends StatefulWidget {
//   const SelectInventoryScreen({super.key});

//   @override
//   State<SelectInventoryScreen> createState() => _SelectInventoryScreenState();
// }

// class _SelectInventoryScreenState extends State<SelectInventoryScreen> {

// final TextEditingController _searchController = TextEditingController();
// String _searchQuery = '';

// void _tapProduct() {
// showDialog(
//     barrierDismissible: false,
//     context: context,
//     builder: (BuildContext context) {

//       return TapProductOptions();

//     },
//   );
//  }

// // List<Inventory> selectedProducts = [];

//   // Function to handle tapping on a product card
//   // This will show a dialog with product details and options

// // void _tapProduct({
// //   required BuildContext context,
// //   required String productName,
// //   required String productLabel,
// //   required String productId,
// //   required String productCategory,
// //   required List<Inventory> selectedProducts,
// // }) {
// //   showDialog(
// //     context: context,
// //     builder: (BuildContext context) {
// //       return InventorySelectProductDialog(
// //         productName: productName, // Pass actual data here
// //         productLabel: productLabel, // Pass actual data here
// //         productId: productId,
// //         productCategory: productCategory,
// //         addProduct: (Inventory newItem) {

// //           // Implement logic for adding the product to the inventory
// //           // For example, you can add it to a list or call a provider method
// //           setState(() {
// //             selectedProducts.add(newItem);
// //           });
          
// //           Navigator.of(context).pop(); // Close dialog after action
// //         },
// //         onClose: () {
// //           Navigator.of(context).pop(); // Close the dialog
// //         },
// //       );
// //     },
// //   );
// //  }

//  @override
//   void initState(){
//     super.initState();
//     _searchController.addListener(_onSearchChanged);
//   }

//   @override
//   void dispose() {
//     _searchController.removeListener(_onSearchChanged);
//     _searchController.dispose();
//     super.dispose();
//   }

//   void _onSearchChanged(){
//     setState(() {
//       _searchQuery = _searchController.text.trim();
//     });
//   }

//   void _showAddNewItemDialog(BuildContext context) {
//   showDialog(
//     context: context,
//     barrierDismissible: false,
//     builder: (BuildContext context) {
//       return AddNewItemDialog();
//     },
//   );
//   }
  

//   @override
//   Widget build(BuildContext context) {
//     final ThemeData theme = Theme.of(context);
    
//    final viewModel = context.watch<SelectInventroyViewmodel>();
   
//    final products = viewModel.items;


//   final filteredProducts = products.where((product) {
//     final query = _searchQuery.toLowerCase();
//     final name = product.itemName.toLowerCase();
//     final label = product.label.toLowerCase();
//     return name.contains(query) || label.contains(query);
//   }).toList();

//     return Scaffold(
//       backgroundColor: theme.scaffoldBackgroundColor,
//       appBar: AppHeader(
//                 title: 'Select Inventory',
//   actions: [
//           Stack(
//             alignment: Alignment.center,
//             children: [
//               IconButton(
//                   icon: Icon(
//                     Icons.add_circle_outline,
//                     color: const Color.fromRGBO(0, 0, 0, 0.867),
//                     size: 34.sp,
//                   ),
//                     onPressed: () {
//                        _showAddNewItemDialog(context);
//                     },
//               ),
//                   Positioned(
//                     top: 1.h,
//                     right: 4.w,
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
//                       decoration: BoxDecoration(
//                         color: Colors.redAccent,
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Text(
//                         'Add New',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 8.sp,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//                         ),
//             ]
//       ),
  
//       body: SafeArea(
//         child: SingleChildScrollView( // Allows the entire screen to scroll if content exceeds
//           padding: EdgeInsets.symmetric(
//             horizontal: AppSpacing.md.w,
//             vertical: AppSpacing.sm.h,
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [

//               AppSearchField(
//                 controller: _searchController,
//                 hintText: 'Search Products',
//                 onChanged: (value) {
                 
//                 },
//               ),
//               SizedBox(height: AppSpacing.lg.h), // Spacing between search bar and grid
//               ReusableGrid<ItemVariation>(
//                 items: filteredProducts,
//                 crossAxisCount: 2,
//                 childAspectRatio: 0.7,
//                 itemBuilder: (context, product, index) {
//                   return ProductCard(
//                     title: "${product.itemName} ${product.label}",
//                     onTap: () {
//                       _tapProduct();
//                     },
//                   );
//                 },
//               ),

//               // Inventory Products Grid
//               // GridView.builder(
//               //   physics: const NeverScrollableScrollPhysics(), // GridView itself does not scroll, outer SingleChildScrollView handles it
//               //   shrinkWrap: true, // Important for GridView inside SingleChildScrollView
//               //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//               //     crossAxisCount: 2, // 2 columns as per screenshot
//               //     crossAxisSpacing: AppSpacing.md.w,
//               //     mainAxisSpacing: AppSpacing.md.h,
//               //     childAspectRatio: childAspectRatio, // Dynamically calculated aspect ratio
//               //   ),
//               //   itemCount: shopItems.length,
//               //   itemBuilder: (context, index) {
//               //     final item = shopItems[index];
//               //     // Check if the item is already selected
//               //     final isSelected = selectedProducts.any((selected) => selected.itemName == item.itemName && selected.label == item.label);
//               //     return SelectInventoryCard(
//               //       productName: StringExtensions('${item.itemName} ${item.label}').capitalize(),
//               //       productsvg: item.categoryName,
//               //       isSelected: isSelected,
//               //       onTap: () {
//               //         // Navigate to product detail screen or edit product
//               //         if (isSelected) {
//               //           // remove the product from selectedProducts if already selected
//               //           setState(() {
//               //             selectedProducts.removeWhere((selected) => selected.itemName == item.itemName && selected.label == item.label);
//               //           });
                        
//               //           return;
//               //         }
//               //         _tapProduct(
//               //           context:context,
//               //           productName: item.itemName,
//               //           productLabel: item.label,
//               //           productId: item.itemId,
//               //           productCategory: item.categoryName,
//               //           selectedProducts: selectedProducts
//               //         );
//               //       },
//               //     );
//               //   },
//               // ),
//               SizedBox(height: AppSpacing.md.h), // Bottom spacing
//             ],
//           ),
//         ),
//       ),
//     // floating button to save product after user selects products
//       floatingActionButton: FloatingActionButton(
//         onPressed: () async{
//         //  use invetory provider to add selected products
//           // if (selectedProducts.isNotEmpty) {
//           //   // Call the provider method to add selected products to inventory
//           //   final inventoryProvider = context.read<InventoryProvider>();

//           //   await inventoryProvider.addMultipleInventories(selectedProducts);

//           //   // Navigator.pushReplacementNamed(context, "/inventory"); // Close the screen after saving
//           //   Navigator.pushNamedAndRemoveUntil(
//           //     context,
//           //     "/inventory",
//           //     ModalRoute.withName("/home"), // keep everything until home
//           //   );
//           // } else {
//           //   ScaffoldMessenger.of(context).showSnackBar(
//           //     SnackBar(content: Text('No products selected')),
//           //   );
//           // }
//         },
//         backgroundColor: theme.primaryColor,
//         child: Icon(Icons.check, size: 30.sp),
//       ),
//     );
//   }
// }



