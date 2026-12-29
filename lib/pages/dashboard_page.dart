import 'package:material_ui/material_ui.dart';
import 'package:meterly/pages/bottom_navigation/home.dart';
import 'package:meterly/pages/bottom_navigation/insights.dart';
import 'package:meterly/pages/bottom_navigation/profile.dart';
import 'package:meterly/pages/bottom_navigation/usage.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  //index 2 is the empty space for the scan button
  List<Widget> lstBottomScreen = [
    const Home(),
    const Usage(),
    const SizedBox(),
    const Insights(),
    const Profile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF4F1F1),
      body: SafeArea(child: lstBottomScreen[_selectedIndex]),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: SizedBox(
        height: 72,
        width: 72,
        child: FloatingActionButton(onPressed: () {
          //todo: open camera to scan meter
},
          backgroundColor: Color(0xFF43603E),
          shape: CircleBorder(),
          child: Icon(
            Icons.center_focus_strong_outlined,
            size: 36,
            color: Colors.white,
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          items: const[
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart_rounded),
            label: 'Usage',
            ),
            BottomNavigationBarItem(
              icon: SizedBox(height: 24),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.lightbulb_outline),
              label: 'Insights',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.account_circle_outlined),
              label: 'Profile',
            ),
          ],
        backgroundColor: Color(0xFFFDF3F3),
        selectedItemColor: Color(0xFF425F3E),
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: TextStyle(fontFamily: "serif"),
        unselectedLabelStyle: TextStyle(fontFamily: "serif"),
        elevation: 0,
        currentIndex: _selectedIndex,
        onTap: (index) {
          if (index == 2) {
            return;
          }
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
