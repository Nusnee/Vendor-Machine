import 'package:flutter/material.dart';
import 'product_page.dart';

void main() {
  runApp(VendingMachineApp());
}

class VendingMachineApp extends StatelessWidget {
  const VendingMachineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Skincare Vending Machine',
      debugShowMaterialGrid: false,
      theme: ThemeData(
        fontFamily: 'Kanit',
        primaryColor: Color(0xFFF06292),
        scaffoldBackgroundColor: Color(0xFFFCE4EC),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: Color(0xFFF06292),
          secondary: Color(0xFFF8BBD0),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFFF06292),
          foregroundColor: Colors.white,
          elevation: 4,
          centerTitle: true,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFFF06292),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        cardTheme: CardTheme(
          color: Color(0xFFF8BBD0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 3,
          margin: EdgeInsets.all(8),
        ),
        tabBarTheme: TabBarTheme(
          indicator: BoxDecoration(
            color: Colors.white, 
            borderRadius: BorderRadius.circular(25),
          ),
          indicatorSize: TabBarIndicatorSize.tab, 
          labelColor: Color(0xFFF06292), 
          unselectedLabelColor: Colors.white, 
          labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          unselectedLabelStyle: TextStyle(
            fontWeight: FontWeight.normal,
            fontSize: 14,
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: ProductsPage(),
    );
  }
}
