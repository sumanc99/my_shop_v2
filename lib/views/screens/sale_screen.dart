import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_shop_v2/data/models/inventory.dart';
import 'package:my_shop_v2/theme/app_theme.dart';
import 'package:my_shop_v2/utils/format_currency.dart';
import 'package:my_shop_v2/view_models/inventroy_viewmodel.dart';

import 'package:my_shop_v2/views/widgets/app_bar.dart';
import 'package:my_shop_v2/views/widgets/app_elevated_button.dart';
import 'package:my_shop_v2/views/widgets/app_grid.dart';
import 'package:my_shop_v2/views/widgets/app_icon_button_rounded.dart';
import 'package:my_shop_v2/views/widgets/app_outline_button.dart';
import 'package:my_shop_v2/views/widgets/app_seacher_field.dart';
import 'package:my_shop_v2/views/widgets/app_text.dart';
import 'package:my_shop_v2/views/widgets/cart_items_overview.dart';
import 'package:my_shop_v2/views/widgets/onpress_oncredit_overview.dart';
import 'package:my_shop_v2/views/widgets/product_card.dart';
import 'package:my_shop_v2/views/widgets/tap_pack_sell_dialog.dart';
import 'package:my_shop_v2/views/widgets/tap_pieces_sell_dialog.dart';
import 'package:provider/provider.dart';


class SaleScreen extends StatefulWidget {
  const SaleScreen({super.key});

  @override
  State<SaleScreen> createState() => _SaleScreenState();
}

class _SaleScreenState extends State<SaleScreen> {

// controller for search bar
final TextEditingController _searchController = TextEditingController();
  
 @override
  void initState(){
    super.initState();
    
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showPackSellDialog(BuildContext context,{
    required Inventory item
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return  TapPackSellDialog(product: item,);
      },
    );
  }

  void _showPiecesSellDialog(BuildContext context,{
    required Inventory item
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return  TapPiecesSellDialog(
          product: item,
        );
      },
    );
  }
  void _showCartItemsDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return  CartItemsOverview();
      },
    );
  }


void _showOptionForPacksOrPieces(
  BuildContext context, {
  required Inventory item,
}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16), // Rounded card
        ),
        title: Text(
          "Choose Unit Type",
          style: TextStyle(fontWeight: FontWeight.w500),
        ),
        content: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ElevatedButton(
            onPressed: () {
                Navigator.of(context).pop();
              _showPackSellDialog(context,
                item: item,
              );
            },
            child: const Text("Packs"),
          ),
          ElevatedButton(
            onPressed: () {
                Navigator.of(context).pop();
               _showPiecesSellDialog(context,
                    item: item,
                );
            },
            child: const Text("Pieces"),
          ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // close dialog
            },
            child: const Text("Cancel"),
          ),
         
        ],
      );
    },
  );
}

void _showonCreditOverviewDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return  OnpressOncreditOverview();
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    final viewModel = context.watch<InventroyViewmodel>();

    final filteredProducts = viewModel.saleInventory;



    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppHeader(
          title: 'Sales',
          actions: [
          IconButton(
              icon: Icon(
                Icons.refresh,
                color: const Color.fromRGBO(0, 0, 0, 0.867),
                size: 34.sp,
              ),
                onPressed: () {
                   viewModel.resetSaleItemsList();
                },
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
                hintText: 'Search Items',
                onChanged:viewModel.filterOnSearchQuery,
              ),

              SizedBox(height: AppSpacing.lg.h),
              if(viewModel.saleInventory.isEmpty)...[
                  Center(child: const CircularProgressIndicator()),
              ]else ...[
              SizedBox(
                height: 0.5.sh,
                child: SingleChildScrollView(
                  child: ReusableGrid<Inventory>(
                    items: filteredProducts,
                    crossAxisCount: 2,
                    childAspectRatio: 0.7,
                    itemBuilder: (context, product, index) {
                      return ProductCard(
                        title: "${product.itemName} ${product.label}".toUpperCase(),
                        onTap: () {

                          final validPack = viewModel.checkProductSaleFieldPackCount(product);
                          final validPiece = viewModel.checkProductSaleFieldPiecesCount(product);

                          if( validPack && validPiece){
                            _showOptionForPacksOrPieces(context,item: product,);
                            return;
                          }

                          if(validPack){
                            _showPackSellDialog(context,
                            item: product,
                            );
                            return;
                          }

                          if(validPiece){
                            _showPiecesSellDialog(context,
                             item: product,
                            );
                            return;
                          }


                          
                        },
                      );
                    },
                  ),
                ),
              ),
              ],

              SizedBox(height: AppSpacing.md.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                 

            Stack(
  clipBehavior: Clip.none,
  children: [
    AppRoundButton(
      icon: Icons.shopping_cart,
      onPressed: () {
        final check = viewModel.saleItems.isEmpty;
        if (check) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("No Item is Selected.")),
          );
          return;
        }
        _showCartItemsDialog(context);
      },
    ),
    if (viewModel.saleItems.isNotEmpty) // only show badge if > 0
            Positioned(
              top: -2, // small offset so it hugs the button
              right: -2,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: Colors.redAccent,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  viewModel.saleItems.length.toString(),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
                AppText(
                  text:  'Total:${formatNumber(viewModel.saleItemsTotal)}',
                  textAlign: TextAlign.center,
                  fontSize: 23,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
                ],
              ),
              SizedBox(height: AppSpacing.xl.h),
              
              Row(
                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: AppOutlinedButton(
                    text: "On Credit",
                    onPressed: (){
                      final check = viewModel.saleItems.isEmpty;
                      if(check){
                         SnackBar snackBar = SnackBar(
                                content: Text("No Item is Selected."),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(snackBar);
                        return;
                      }

                      _showonCreditOverviewDialog(context);
                    },
                    ),
                  ),
                  SizedBox(width: AppSpacing.lg.h),
                  Expanded(
                    child: AppElevatedButton(text: "Paid",
                    onPressed: ()async{
                        final check = viewModel.saleItems.isEmpty;
                        if(check){
                          SnackBar snackBar = SnackBar(
                                  content: Text("No Item is Selected."),
                                );
                                ScaffoldMessenger.of(context).showSnackBar(snackBar);
                          return;
                        }

                      await viewModel.saveSalesItems("paid");
                      
                      Navigator.pushReplacementNamed(context,"/salereceipt");
                  }),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
      
    );
  }
}
