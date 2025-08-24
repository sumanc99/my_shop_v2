  import 'package:flutter/material.dart';
  import 'package:flutter_screenutil/flutter_screenutil.dart';
  import 'package:my_shop_v2/theme/app_theme.dart'; 

  class HomeScreen extends StatelessWidget {
    const HomeScreen({super.key});


    @override
    Widget build(BuildContext context) {
      final ThemeData theme = Theme.of(context);

      // Define the list of menu items for the grid
      final List<Map<String, dynamic>> menuItems = [
        {'icon': Icons.shopping_cart, 'label': 'Sales', "route":"/sale"},
        {'icon': Icons.inventory_2, 'label': 'Inventory', "route":"/inventory"},
        {'icon': Icons.list_alt, 'label': 'Daily Record', "route":"/dailyrecord"},
        {'icon': Icons.history, 'label': 'Sales History', "route":"/salehistory"},
        {'icon': Icons.person, 'label': 'Debtors', "route":"/debtors"}, 
        // {'icon': Icons.category, 'label': 'Products', "route":"/shopitems"}, 
        {'icon': Icons.assignment_return, 'label': 'Return', "route":"/return"},
        // {'icon': Icons.receipt, 'label': 'Set Receipt', "route":""},
      ];

      return Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        appBar: AppBar(
          title: Text(
            'My Shop',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.black87,
              fontSize: 29.sp,
            ),
          ),
          centerTitle:false,
          backgroundColor: theme.scaffoldBackgroundColor,
          elevation: 0,
          scrolledUnderElevation: 0, 
          surfaceTintColor: Colors.transparent,
        
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.md.w, // Scale horizontal padding
              vertical: AppSpacing.sm.h,   // Scale vertical padding
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                SizedBox(height: AppSpacing.xl.h), // Spacing between search bar and grid

                // Menu Grid
                GridView.builder(
                  shrinkWrap: true, // Takes only necessary space
                  physics: const NeverScrollableScrollPhysics(), // Grid itself does not scroll
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // 2 items per row
                    crossAxisSpacing: AppSpacing.md.w, // Spacing between columns
                    mainAxisSpacing: AppSpacing.md.h, // Spacing between rows
                    childAspectRatio: 0.9, // Adjust aspect ratio as needed for the cards
                  ),
                  itemCount: menuItems.length, 
                  itemBuilder: (context, index) {
                    final item = menuItems[index];
                    return HomeGridCard(
                      iconData: item['icon'] as IconData,
                      label: item['label'] as String,
                      onTap: () {
                        Navigator.pushNamed(context,item['route']);
                      },
                    );
                  },
                ),
                SizedBox(height: AppSpacing.md.h), // Bottom padding
              ],
            ),
          ),
        ),
      );
    }
  }

  // Reusable Widget for Home Screen Grid Cards
  class HomeGridCard extends StatelessWidget {
    final IconData iconData;
    final String label;
    final VoidCallback onTap;

    const HomeGridCard({
      super.key,
      required this.iconData,
      required this.label,
      required this.onTap,
    });

    @override
    Widget build(BuildContext context) {
      final ThemeData theme = Theme.of(context);

      return Card(
        elevation: theme.cardTheme.elevation,
        shape: theme.cardTheme.shape,
        color: theme.cardTheme.color,
        child: InkWell( // Use InkWell for tap feedback
          onTap: onTap,
          borderRadius: theme.cardTheme.shape is RoundedRectangleBorder
              ? (theme.cardTheme.shape as RoundedRectangleBorder).borderRadius as BorderRadius?
              : BorderRadius.circular(AppSpacing.md.r), // Fallback if shape is not RoundedRectangleBorder
          child: Padding(
            padding: EdgeInsets.all(AppSpacing.md.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  iconData,
                  size: 80.sp, // Large icon size, scaled by sp
                  color: Colors.black87, // Using primary color for icons
                ),
                SizedBox(height: AppSpacing.sm.h), // Spacing between icon and label
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600, // Slightly less bold than displayLarge for labels
                    // Color inherited from theme.textTheme
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }