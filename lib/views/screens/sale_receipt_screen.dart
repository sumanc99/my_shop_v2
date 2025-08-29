import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_shop_v2/data/models/sales.dart';
import 'package:my_shop_v2/theme/app_theme.dart';
import 'package:my_shop_v2/utils/format_currency.dart';
import 'package:my_shop_v2/utils/format_quantity.dart';
import 'package:my_shop_v2/view_models/inventroy_viewmodel.dart';
import 'package:my_shop_v2/views/widgets/app_text.dart';
import 'package:intl/intl.dart';

import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

class SaleReceiptScreen extends StatelessWidget {
  
 

  // credit or paid
  // final saleType 

  const SaleReceiptScreen(
  {
    super.key,
  }
  );

   double _setSaleItemsTotal(List<Sale> saleItems){
     
    final total = saleItems.fold<double>(
          0,
          (sum, item) {
            return sum +   (item.totalAmount);
          },
      );

    return total;
   
  }


  // Estimate the height of a single item row (Text height + vertical padding)
  // You might need to fine-tune this value based on your exact text styles and screen densities.
  static const double singleItemRowHeight = 28.0; // Approx. 20.h for text + 2*4.h for padding



  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    // Calculate the total height for 10 items
    final double listViewHeight = singleItemRowHeight.h * 10;

    final viewModel = context.watch<InventroyViewmodel>();
    

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        // Wrap the main content in SingleChildScrollView if the entire screen might scroll
        // if the list and other elements exceed screen height.
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.md.w,
            vertical: AppSpacing.sm.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center, // Center the header
            children: [
              SizedBox(height: AppSpacing.xl.h),

              // Business Name
              Text(
                viewModel.shopDetail!.shopName.toUpperCase(),
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  fontSize: 20.sp,
                  overflow: TextOverflow.ellipsis
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: AppSpacing.sm.h),

              // Business Address
              Text(
                viewModel.shopDetail!.shopAddress.toUpperCase(),
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: Colors.black54,
                  fontSize: 16.sp,
                  overflow: TextOverflow.ellipsis
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: AppSpacing.md.h),
              Divider(color: Colors.grey[300], thickness: 1.h),
              SizedBox(height: AppSpacing.sm.h),

              // List of Items - Now with fixed height and scrollable
              Padding(
                padding: EdgeInsets.all(8.0.w),
                child: SizedBox( // <<< Added SizedBox to give ListView a fixed height
                  height: listViewHeight, // Calculated height for 10 items
                  child: ListView.builder(
                    // physics: const AlwaysScrollableScrollPhysics(), // Ensures scrolling is always enabled
                    itemCount: viewModel.receiptsaleItems.length,
                    itemBuilder: (context, index) {
                      final item = viewModel.receiptsaleItems[index];
                      return _buildCard(context, 
                      itemNameAndLabel: "${item.itemName} ${item.label}", 
                      description: item.unitType, 
                      qty: item.quantity, 
                      price: item.unitPrice, 
                      discount: item.discount!, 
                      total: item.totalAmount
                      );
                    
                      
                    },
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.xl.h),

              // Total Amount
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: EdgeInsets.only(right: AppSpacing.sm.w),
                  child: Row( // Changed to Row to put "Total:" and amount on one line
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.baseline, // Align baselines of text
                    textBaseline: TextBaseline.alphabetic, // Required for crossAxisAlignment.baseline
                    children: [
                      Text(
                        'Total Items: ${viewModel.receiptsaleItems.length}',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                          fontSize: 19.sp,
                        ),
                      ),
                     
                      SizedBox(width: AppSpacing.sm.w), // Space between "Total:" and amount
                      Flexible(
                        child: Text(
                          "Total: ${formatNumber(_setSaleItemsTotal(viewModel.receiptsaleItems))}",
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                            fontSize: 19.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.xl.h),

              // Share Receipt Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async{

                    await generateAndShareReceipt(
                      purchasedItems: viewModel.receiptsaleItems,
                      shopName: viewModel.shopDetail!.shopName,
                      shopAddress: viewModel.shopDetail!.shopAddress,
                    );
                    
                     Navigator.pushReplacementNamed(context,"/home");
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green, // Green color as per image
                    padding: EdgeInsets.symmetric(vertical: AppSpacing.md.h),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                  ),
                  child: Text(
                    'Share Receipt',
                    style: theme.elevatedButtonTheme.style?.textStyle?.resolve({})?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Colors.white, // Text color for green button
                    ),
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.md.h),

             
            ],
          ),
        ),
      ),
    );
  }
}


Widget _buildCard(context,{
  required String itemNameAndLabel,
  required String description,
  required double qty,
  required double price,
  required double discount,
  required double total,
}) {
  final ThemeData theme = Theme.of(context);
  return 
  Card(
    elevation: 0,
    color: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10.r),
      side: BorderSide(color: Colors.grey[300]!, width: 1.w),
    ),
    child: Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md.w, 
        vertical: AppSpacing.md.h,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            text:"item: $itemNameAndLabel".toUpperCase(), 
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w500,
              overflow:TextOverflow.ellipsis,
            )
          ),
          SizedBox(height: 6.h),
          AppText(
            text:"description: $description".toUpperCase(),
             style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w500
          )),
           SizedBox(height: 6.h),
          AppText(
            text:"QTY: ${formatQuantity(qty)}",
             style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w500
          )),
           SizedBox(height: 6.h),
          AppText(
            text:"price: ${formatNumber(price)}".toUpperCase(),
             style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w500
          )),
           SizedBox(height: 6.h),
          AppText(
            text:"discount: ${formatNumber(discount)}".toUpperCase(),
             style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w500
          )),
           SizedBox(height: 6.h),
          AppText(
            text:"total: ${formatNumber(total)}".toUpperCase(),
             style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w500
          )),
        ],
      ),
    ),
  );
}



Future<void> generateAndShareReceipt({
  required List<Sale> purchasedItems,
  required String shopName,
  required String shopAddress,
}) async {
  // Create a PDF document
  final pdf = pw.Document();

  // --- Start of Data for the Receipt ---

  // final String transactionId = 'TX987654321';

  // formating transaction date
  DateTime currentDate = DateTime.now();
  // define the date format
  DateFormat formatter = DateFormat('dd-MM-yyyy');
  // storing the date 
  final String transactionDate = formatter.format(currentDate); // Using current date for example


  // format number from 1000 to 1,000
  final numberFormatter = NumberFormat.decimalPattern('en_NG');
  // Calculate the total amount
  double subTotal = 0;
  for (var item in purchasedItems) {
    subTotal += item.totalAmount;
  }
  double grandTotal = subTotal; // For simplicity, no tax/discount applied here.
  // --- End of Data for the Receipt ---

  // Add content to the PDF
  pdf.addPage(
    pw.Page(
      build: (pw.Context context) => pw.Center(
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.center,
          children: [
            pw.Text(
              'Purchased Receipt',
              style: pw.TextStyle(
                fontSize: 32,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 18),
            pw.Text(
              shopName.toUpperCase(),
              style: pw.TextStyle(
                fontSize: 18, 
                fontWeight: pw.FontWeight.bold,
              ),
              textAlign: pw.TextAlign.center,
            ),
            pw.Text(
              shopAddress.toUpperCase(),
              style: pw.TextStyle(
                fontSize: 14
              ),
              textAlign: pw.TextAlign.center,
            ),
            pw.SizedBox(height: 20), // Spacing before transaction details

            // Transaction Details
            // pw.Text(
            //   'Transaction ID: $transactionId',
            //   style: pw.TextStyle(fontSize: 12),
            // ),
            // pw.SizedBox(height: 8),

            pw.Text(
              'Date: $transactionDate',
              style: pw.TextStyle(fontSize: 12),
            ),
            pw.SizedBox(height: 25), // More space before item list
            
            pw.Text(
              'Total Purchased Items: ${purchasedItems.length}',
              style: pw.TextStyle(fontSize: 12,fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 16),

            // Itemized list using pw.Table
            // ... (previous code)

            // Itemized list using pw.TableHelper (updated from pw.Table)
            pw.TableHelper.fromTextArray( 
              headers: ['QTY', 'Item Description', 'AMOUNT'], // Table headers
              data: purchasedItems.map((item) => [
                formatQuantity(item.quantity),
                '${item.itemName} ${item.label} ${item.unitType}'.toUpperCase(),
               // Format amount ₦
                numberFormatter.format(item.totalAmount)
              ]).toList(),
              border: pw.TableBorder.all(color: PdfColors.black), // Add borders for clarity
              headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              cellAlignment: pw.Alignment.centerLeft, // Align content in cells
              columnWidths: { // Adjust column widths for better layout
                0: const pw.FlexColumnWidth(1), // QTY
                1: const pw.FlexColumnWidth(3), // ITEM
                2: const pw.FlexColumnWidth(2), // AMOUNT
              },
              cellPadding: pw.EdgeInsets.symmetric(vertical: 5, horizontal: 8), // Padding inside cells
            ),

            pw.SizedBox(height: 15), // Spacing after table

            // Total section
            pw.Align( // Use Align to push totals to the right within the centered column
              alignment: pw.Alignment.centerRight,
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.end, // Align contents of this column to the right
                children: [
                 pw.SizedBox(height: 8),
                  // pw.Divider(height: 10, thickness: 1), // A line before the grand total
                  pw.Text(
                    'TOTAL: ${numberFormatter.format(grandTotal)}',
                    style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 20), // Larger for grand total
                  ),
                ]
              )
            ),
            pw.SizedBox(height: 25), // More space before thank you message

            pw.Text(
              'Thank you for your purchase!',
              style: pw.TextStyle(fontSize: 16, fontStyle: pw.FontStyle.italic),
            ),
            pw.SizedBox(height: 10),
            pw.Text(
              'Please come again!',
              style: pw.TextStyle(fontSize: 12),
            ),
            pw.SizedBox(height: 20), // Final spacing
            pw.Text(
              '** All prices are in NGN **', // Example currency note
              style: pw.TextStyle(fontSize: 10, color: PdfColors.grey500),
            ),
          ],
        ),
      ),
    ),
  );

  // Save the PDF to a temporary directory
  final outputDir = await getTemporaryDirectory();
  final file = File('${outputDir.path}/receipt.pdf');
  await file.writeAsBytes(await pdf.save());

  // Share using the updated method
  await SharePlus.instance.share(
    ShareParams(
      text: 'Here is your receipt from My Store!',
      subject: "Your Hot Market Receipt",
      files: [XFile(file.path)],
      sharePositionOrigin: const Rect.fromLTWH(0, 0, 10, 10),
    ),
  );

  // Optional: Delete the file after sharing
  // if (await file.exists()) {
  //   await file.delete();
  // }
}