import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_shop_v2/data/models/inventory.dart';
// import 'package:my_shop_v1/models/inventory.dart';
// import 'package:my_shop_v1/providers/inventory_provider.dart';
import 'package:my_shop_v2/theme/app_theme.dart';
import 'package:my_shop_v2/view_models/inventroy_viewmodel.dart';
import 'package:my_shop_v2/views/widgets/add_new_item_dialog.dart';
import 'package:my_shop_v2/views/widgets/app_bar.dart';
import 'package:my_shop_v2/views/widgets/app_grid.dart';
import 'package:my_shop_v2/views/widgets/app_seacher_field.dart';
import 'package:my_shop_v2/views/widgets/product_card.dart';
import 'package:my_shop_v2/views/widgets/tap_product_overview.dart';
import 'package:my_shop_v2/views/widgets/total_inventory_value_dialog.dart';
// import 'package:my_shop_v1/utils/format_currency.dart';
// import 'package:my_shop_v1/widgets/inventory_product_card.dart';
// import 'package:my_shop_v1/widgets/inventory_product_overview_dialog.dart';
import 'package:provider/provider.dart';

// --- InventoryScreen Widget ---
class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {

//   void _showDaySaleSummary(BuildContext context,{
//      required List<Inventory> inventories,
//   }){
//     final ThemeData theme = Theme.of(context);
//     final double totalPiecesValue = _totalPiecesValue(inventories: inventories);
//     final double totalPacksValue = _totalPacksValue(inventories: inventories);
//       showDialog(
//         barrierDismissible: false,
//         context: context,
//         builder: (BuildContext context) {
//             return Padding(
//               padding: EdgeInsets.all(16.0.w),
//               child: AlertDialog(
//                 title: Row(
//                   children: [
//                     Flexible(child: Text("Total Inventory Value",
//                       style: theme.elevatedButtonTheme.style?.textStyle?.resolve({})?.copyWith(
//                         fontSize: 25.sp,
//                         color: Colors.black87,
//                       ),
//                     )),
//                   ],
//                 ),
//                 content: Column(
//                   mainAxisSize: MainAxisSize.min, 
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                     children: [
//                       Flexible(
//                         child: Text(
//                           'Pieces: ${formatNumber(totalPiecesValue)}',
//                           style: theme.elevatedButtonTheme.style?.textStyle?.resolve({})?.copyWith(
//                             fontWeight: FontWeight.w500,
//                             fontSize: 23.sp,
//                             color: Colors.black87,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 12.h),
//                   Row(
//                     children: [
//                       Flexible(
//                         child: Text(
//                           'Packs: ${formatNumber(totalPacksValue)}',
//                           style: theme.elevatedButtonTheme.style?.textStyle?.resolve({})?.copyWith(
//                             fontWeight: FontWeight.w500,
//                             fontSize: 23.sp,
//                             color: Colors.black87,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 12.h),
//                   Row(
//                     children: [
//                       Flexible(
//                         child: Text(
//                           'Total: ${formatNumber(totalPiecesValue + totalPacksValue)}',
//                           style: theme.elevatedButtonTheme.style?.textStyle?.resolve({})?.copyWith(
//                             fontWeight: FontWeight.w600,
//                             fontSize: 23.sp,
//                             color: Colors.black87,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   ],
//                 ),

//                 actions: [
//                   Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     TextButton(
//                       onPressed: () {
//                         Navigator.pop(context);
//                       },
//                       child: const Text('Close'),
//                     ),
//                   ],
//                 ),
//               ],
                
//               )
//             );
//         }
//       );
//   }

//  double _totalPacksValue({
//     required List<Inventory> inventories,
//   }){
  
//   /// Separate packs 
// final packs = inventories.where((item) => item.packCount !=0 && item.packCount !=null).toList();

// /// Calculate totals
// final totalPacksValue = packs.fold<double>(
//   0,
//   (sum, item) {
//     final price = item.packPrice;
//     final count = item.packCount;
//     return sum +   (price! * count!);
//   },
// );



// return totalPacksValue;

      
// }

// double _totalPiecesValue({
//     required List<Inventory> inventories,
// }){
  
//   /// Separate  pieces
// final pieces = inventories.where((item) => item.piecesCount! !=0 && item.piecesCount !=null).toList();

// // calculate totals
// final totalPiecesValue = pieces.fold<double>(
//   0,
//   (sum, item) {
//     final price = item.piecePrice;
//     final count = item.piecesCount;
//     return sum +  (price! * count!);
//   },
// );

//  return totalPiecesValue;

      
// }
  // controller for search bar
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
 @override
  void initState(){
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(){
    setState(() {
      _searchQuery = _searchController.text.trim();
    });
  }


 
  // void _showProductOverview({
  //   required BuildContext context,
  //   required Inventory item,
  // } 
  void _showProductOverview(BuildContext context,{
  required Inventory item,
  }) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return TapProductOverview(
          product: item,
        );
      },
    );
  }

  void _showAddNewItemDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return AddNewItemDialog();
    },
  );
  }

  void _showInventoryOverview(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return  TotalInventoryOverview();
      },
    );
  }
  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    final viewModel = context.watch<InventroyViewmodel>();

    final products = viewModel.items.reversed.toList();


    final filteredProducts = products.where((product) {
      final query = _searchQuery.toLowerCase();
      final name = product.itemName.toLowerCase();
      final label = product.label.toLowerCase();
      return name.contains(query) || label.contains(query);
    }).toList();



    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppHeader(
                title: 'Inventory',
                actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                  icon: Icon(
                    Icons.add_circle_outline,
                    color: const Color.fromRGBO(0, 0, 0, 0.867),
                    size: 34.sp,
                  ),
                    onPressed: () {
                       _showAddNewItemDialog(context);
                    },
              ),
                  Positioned(
                    top: 1.h,
                    right: 4.w,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.redAccent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'Add New',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 8.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
                        ),
            ]
        ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.md.w,
            vertical: AppSpacing.sm.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              

            
              AppSearchField(
                controller: _searchController,
                hintText: 'Search Inventory',
                onChanged: (value) {
                  // viewModel.searchInventory(value);
                },
              ),

              SizedBox(height: AppSpacing.lg.h),
              ReusableGrid<Inventory>(
                items: filteredProducts,
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                itemBuilder: (context, product, index) {
                  return ProductCard(
                    title: "${product.itemName} ${product.label}".toUpperCase(),
                    onTap: () {
                      // _tapProduct();
                      _showProductOverview(context,item:product);
                    },
                  );
                },
              ),

              SizedBox(height: AppSpacing.md.h),
            ],
          ),
        ),
      ),
       // floating button to show daily sale summary
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          _showInventoryOverview(context);
        },
        backgroundColor: theme.primaryColor,
        child: Icon(Icons.account_balance, size: 30.sp),
      ),
    );
  }
}

