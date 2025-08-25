// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// // import 'package:intl/intl.dart';
// // import 'package:my_shop_v1/models/inventory.dart';
// import 'package:my_shop_v2/theme/app_theme.dart';
// import 'package:my_shop_v2/utils/currency_input_formatter.dart';
// import 'package:my_shop_v2/views/widgets/app_elevated_button.dart';
// import 'package:my_shop_v2/views/widgets/app_text.dart';
// import 'package:my_shop_v2/views/widgets/app_text_field.dart'; // Assuming AppColors and AppSpacing are defined here

// // // This is the dialog widget itself
// // class InventorySelectProductDialog extends StatefulWidget {
// //   final String productName;
// //   final String productLabel;
// //   final String productId; // Product ID to uniquely identify the product
// //   final String productCategory; // Category of the product
// //   final Function(Inventory product) addProduct; // Callback for adding product to inventory
// //   final VoidCallback onClose;        // Callback for when close (X) icon is pressed
  
// //  const InventorySelectProductDialog({
// //     super.key,
// //     required this.productName,
// //     required this.productLabel,
// //     required this.productId,
// //     required this.productCategory,
// //     required this.addProduct,
// //     required this.onClose,
// //   });

// //   @override
// //   State<InventorySelectProductDialog> createState() => _InventorySelectProductDialogState();
// // }

// // class _InventorySelectProductDialogState extends State<InventorySelectProductDialog> {


// //   @override
// //   Widget build(BuildContext context) {
// //     final ThemeData theme = Theme.of(context);
 

// //     return Dialog(
// //       shape: RoundedRectangleBorder(
// //         borderRadius: BorderRadius.circular(20.r), // Rounded corners for the dialog itself
// //       ),
// //       elevation: 0,
// //       backgroundColor: Colors.transparent, // Make dialog background transparent to show custom content
// //       child: SingleChildScrollView(
// //         child: Container(
// //           // Constrain the size of the dialog content
// //           width: 300.w, 
// //           padding: EdgeInsets.all(AppSpacing.md.w),
// //           decoration: BoxDecoration(
// //             color: Colors.white, // White background for the content card
// //             borderRadius: BorderRadius.circular(20.r),
// //           ),
// //           child: Column(
// //             mainAxisSize: MainAxisSize.min, // Wrap content vertically
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Align(
// //                 alignment: Alignment.topRight,
// //                 child: IconButton(
// //                   icon: Icon(Icons.close, color: Colors.black87, size: 24.sp), // Close icon
// //                   onPressed: widget.onClose,
// //                 ),
// //               ),
// //               SizedBox(height: AppSpacing.sm.h),
        
// //               // Product Details Card (within the dialog)
// //               Card(
// //                 elevation: 0, // No extra elevation for inner card
// //                 color: Colors.white,
// //                 shape: RoundedRectangleBorder(
// //                   borderRadius: BorderRadius.circular(15.r),
// //                   side: BorderSide(color: Colors.grey[300]!, width: 1.w), // Slight border like in image
// //                 ),
// //                 child: Padding(
// //                   padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.w, vertical: AppSpacing.md.h),
// //                   child: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                        Row(
// //                         children: [
// //                          
// //                       // input with label pack
// //                       Row(
// //                         children: [
// //                           Flexible(
// //                             child: TextField(
// //                               keyboardType: TextInputType.number, // Numeric input for packs
// //                               controller: _packsCountController,
// //                               decoration: InputDecoration(
// //                                 labelText: 'Packs',
// //                                 border: OutlineInputBorder(
// //                                   borderRadius: BorderRadius.circular(8.r),
// //                                 ),
// //                               ),
// //                             ),
// //                           ),
// //                           SizedBox(width: AppSpacing.lg.w),
// //                           Flexible(
// //                             child: TextField(
// //                               keyboardType: TextInputType.number, // Numeric input for packs
// //                               controller: _packPriceController,
// //                               decoration: InputDecoration(
// //                                 labelText: 'Price',
// //                                 border: OutlineInputBorder(
// //                                   borderRadius: BorderRadius.circular(8.r),
// //                                 ),
// //                               ),
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                       SizedBox(height: AppSpacing.lg.h),
// //                       // input with label pieces
// //                       Row(
// //                         children: [
// //                           Flexible(
// //                             child: TextField(
// //                               keyboardType: TextInputType.number,
// //                               controller: _piecesCountController,
// //                               decoration: InputDecoration(
// //                                 labelText: 'Pieces',
// //                                 border: OutlineInputBorder(
// //                                   borderRadius: BorderRadius.circular(8.r),
// //                                 ),
// //                               ),
// //                             ),
// //                           ),
// //                           SizedBox(width: AppSpacing.lg.w),
// //                           Flexible(
// //                             child: TextField(
// //                               keyboardType: TextInputType.number, // Numeric input for pieces
// //                               controller: _piecePriceController,
// //                               decoration: InputDecoration(
// //                                 labelText: 'Price',
// //                                 border: OutlineInputBorder(
// //                                   borderRadius: BorderRadius.circular(8.r),
// //                                 ),
// //                               ),
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                       SizedBox(height: AppSpacing.lg.h),
                      
// //                     ],
// //                   ),
// //                 ),
// //               ),
// //               SizedBox(height: AppSpacing.lg.h),
        
// //               // add product to inventory button
// //               SizedBox(
// //                 width: double.infinity,
// //                 child: ElevatedButton(
// //                   onPressed: (){
// //                     // 1. Parse the input values
// //                     final double? packsCount = double.tryParse(_packsCountController.text.replaceAll(RegExp(r'[^0-9]'), ''));
// //                     final double? packPrice = double.tryParse(_packPriceController.text.replaceAll(RegExp(r'[^0-9]'), ''));
// //                     final double? piecesCount = double.tryParse(_piecesCountController.text.replaceAll(RegExp(r'[^0-9]'), ''));
// //                     final double? piecePrice = double.tryParse(_piecePriceController.text.replaceAll(RegExp(r'[^0-9]'), ''));

// //                     // This helps us distinguish between truly empty fields and partially filled ones.
// //                       bool isPacksPartiallyEntered = _packsCountController.text.isNotEmpty || _packPriceController.text.isNotEmpty;
// //                       bool isPiecesPartiallyEntered = _piecesCountController.text.isNotEmpty || _piecePriceController.text.isNotEmpty;

// //                     // Define conditions for a valid and complete entry for each type
// //                     bool isPacksFullyValid = (packsCount != null && packsCount > 0) && (packPrice != null && packPrice > 0);
// //                     bool isPiecesFullyValid = (piecesCount != null && piecesCount > 0) && (piecePrice != null && piecePrice > 0);

// //                     // Condition A: Neither packs nor pieces were entered at all, or both were entered incompletely
// //                     if (!isPacksPartiallyEntered && !isPiecesPartiallyEntered) {
// //                       ScaffoldMessenger.of(context).showSnackBar(
// //                           SnackBar(
// //                             content: Text('Please enter valid Input.'),
// //                             backgroundColor: Colors.red,
// //                           ),
// //                       );
// //                       return;
// //                     }
// //                     // Condition B: If packs were partially entered but are NOT fully valid
// //                     if (isPacksPartiallyEntered && !isPacksFullyValid) {
// //                       ScaffoldMessenger.of(context).showSnackBar(
// //                           SnackBar(
// //                             content: Text('Please enter valid Packs and Price.'),
// //                             backgroundColor: Colors.red,
// //                           ),
// //                       );
// //                       return;
// //                     }
// //                     // Condition C: If pieces were partially entered but are NOT fully valid
// //                     if (isPiecesPartiallyEntered && !isPiecesFullyValid) {
// //                       ScaffoldMessenger.of(context).showSnackBar(
// //                           SnackBar(
// //                             content: Text('Please enter valid Pieces and Price.'),
// //                             backgroundColor: Colors.red,
// //                           ),
// //                       );
// //                       return;
// //                     }
                    


// //                     // 3. Create the Inventory object
// //                     final Inventory newItem = Inventory(
// //                       itemId: widget.productId, // Use the product ID passed to the dialog
// //                       itemName: widget.productName,
// //                       label: widget.productLabel,
// //                       packCount: packsCount ?? 0, // Default to 0 if null
// //                       packPrice: packPrice ?? 0.0, // Default to 0.0 if null
// //                       piecesCount: piecesCount ?? 0, // Default to 0 if null
// //                       piecePrice: piecePrice ?? 0.0, // Default to 0.0
// //                       categoryName: widget.productCategory, // Use the product category passed to the dialog
// //                       createdAt: DateTime.now(),
// //                     );
// //                     widget.addProduct(newItem);
// //                   },
// //                   style: ElevatedButton.styleFrom(
// //                     backgroundColor: theme.colorScheme.primary, // Blue color as seen in image
// //                     padding: EdgeInsets.symmetric(vertical: AppSpacing.md.h),
// //                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
// //                   ),
// //                   child: Text(
// //                     'Add Product to Inventory',
// //                     style: theme.elevatedButtonTheme.style?.textStyle?.resolve({})?.copyWith(
// //                       fontWeight: FontWeight.w600,
// //                       color: Colors.white,
// //                     ),
// //                   ),
// //                 ),
// //               ),
// //               SizedBox(height: AppSpacing.md.h), // Bottom spacing for dialog
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// class TapProductOptions extends StatefulWidget {
//   const TapProductOptions({super.key});

//   @override
//   State<TapProductOptions> createState() => _TapProductOptionsState();
// }

// class _TapProductOptionsState extends State<TapProductOptions> {

   
//     // pack
//     final _packPriceController = TextEditingController();
//     final _packsCountController = TextEditingController();

//     // pieces
//     final _piecePriceController = TextEditingController();
//     final _piecesCountController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     final ThemeData theme = Theme.of(context);
//     return Dialog(
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(20.r),
//       ),
//       elevation: 0,
//       backgroundColor: Colors.transparent,
      
//       child: SingleChildScrollView(
//         child: Container(
//           width: 300.w, 
//           padding: EdgeInsets.all(AppSpacing.md.w),
//             decoration: BoxDecoration(
//               color: Colors.white, // White background for the content card
//               borderRadius: BorderRadius.circular(10.r),
//           ),
//           child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//              Align(
//                 alignment: Alignment.topRight,
//                 child: IconButton(
//                   icon: Icon(Icons.close, color: Colors.black87, size: 24.sp), // Close icon
//                   // onPressed: widget.onClose,
//                   onPressed:() => Navigator.pop(context),
//                 ),
//               ),
//               SizedBox(height: AppSpacing.sm.h),
//               Card(
//                 elevation: 0, // No extra elevation for inner card
//                 color: Colors.white,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(15.r),
//                   side: BorderSide(color: Colors.grey[300]!, width: 1.w), // Slight border like in image
//                 ),
//                 child: Padding(
//                   padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.w, vertical: AppSpacing.md.h),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                        Row(
//                         children: [
//                           Flexible(
//                             child: AppText(
//                               text: "coca cola 35cl".toUpperCase(),
//                               style: theme.textTheme.titleMedium?.copyWith(
//                                   fontWeight: FontWeight.w600, 
//                               ),
//                               fontSize: 18,
//                             ),
//                           ),
                        
//                         ],
//                        ),
//                       SizedBox(height: AppSpacing.md.h),
//                       // pack count and price
//                       Row(
//                         children: [

//                           Flexible(
//                             child: AppTextField(
//                               labelText: "Packs",
//                               controller: _packsCountController,
//                               inputFormatters: [ThousandsSeparatorInputFormatter()],
//                               keyboardType: TextInputType.number,
//                             ),
//                           ), 
//                           SizedBox(width: AppSpacing.lg.w),
//                           Flexible(
//                             child: AppTextField(
//                               labelText: "Price",
//                               controller: _packPriceController,
//                               keyboardType: TextInputType.number,
//                               inputFormatters: [ThousandsSeparatorInputFormatter()],
//                             ),
//                           ),
                        
//                         ],
//                        ),
//                          SizedBox(height: AppSpacing.lg.h),
//                       //  pieces price and count
//                        Row(
//                         children: [

//                           Flexible(
//                             child: AppTextField(
//                               labelText: "Pieces",
//                               controller: _piecesCountController,
//                               inputFormatters: [ThousandsSeparatorInputFormatter()],
//                               keyboardType: TextInputType.number,
//                             ),
//                           ), 
//                           SizedBox(width: AppSpacing.lg.w),
//                           Flexible(
//                             child: AppTextField(
//                               labelText: "Price",
//                               controller: _piecePriceController,
//                               keyboardType: TextInputType.number,
//                               inputFormatters: [ThousandsSeparatorInputFormatter()],
//                             ),
//                           ),
                        
//                         ],
//                        ),
//                   SizedBox(height: AppSpacing.lg.h),
//                 SizedBox(
//                   width: double.infinity,
//                   child:  AppElevatedButton(
//                       text: "AddNew Item",
//                         onPressed: ()async{
//                       },
//                     ),
//                 ),
                    
                    
//               ]))
//               ),
//           ],
//           ),
//         ),
//       ),
//     );
//   }
// }


// // Row(
// //                         children: [
// //                           Flexible(
// //                             child: TextField(
// //                               keyboardType: TextInputType.number, // Numeric input for packs
// //                               controller: _packsCountController,
// //                               decoration: InputDecoration(
// //                                 labelText: 'Packs',
// //                                 border: OutlineInputBorder(
// //                                   borderRadius: BorderRadius.circular(8.r),
// //                                 ),
// //                               ),
// //                             ),
// //                           ),
// //                           SizedBox(width: AppSpacing.lg.w),
// //                           Flexible(
// //                             child: TextField(
// //                               keyboardType: TextInputType.number, // Numeric input for packs
// //                               controller: _packPriceController,
// //                               decoration: InputDecoration(
// //                                 labelText: 'Price',
// //                                 border: OutlineInputBorder(
// //                                   borderRadius: BorderRadius.circular(8.r),
// //                                 ),
// //                               ),
// //                             ),
// //                           ),
// //                         ],
// //                       ),
