import 'package:flutter/material.dart';
import 'package:shopping_app/application/presentation/history/history_screen.dart';
import 'package:shopping_app/application/presentation/home/home_screen.dart';
import 'package:shopping_app/application/presentation/orders/orders_screen.dart';
import 'package:shopping_app/application/presentation/profile/profile_screen.dart';

class BottomSheet extends StatefulWidget {
   BottomSheet({super.key});

  @override
  State<BottomSheet> createState() => _BottomSheetState();
}

class _BottomSheetState extends State<BottomSheet> {
   int _currentIndex = 0;

   final List<Widget> _screens = [
     HomeScreen(),
     OrdersScreen(),
     HistoryScreen(),
     ProfileScreen()
   ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
         currentIndex: _currentIndex,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          onTap: (index){
            _currentIndex =  index;
            setState((){

            });
          },
          items:const [
            BottomNavigationBarItem(icon: Icon(Icons.home),
             label: 'Home'
            ),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_bag),
                label: 'Orders'
            ),
            BottomNavigationBarItem(icon: Icon(Icons.history),
                label: 'History'
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person),
                label: 'Profile'
            ),

          ]

      ),
    );
  }
}