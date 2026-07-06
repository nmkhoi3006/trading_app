import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:tradding_app/screens/home_page.dart';
import 'package:tradding_app/screens/market_page.dart';
import 'package:tradding_app/screens/profile_page.dart';
import 'package:tradding_app/screens/trade_page.dart';
import 'package:tradding_app/widgets/bottomNavBar/custom_nav_bar.dart';

class _MainPageState extends State<MainPage> {
  final PersistentTabController _controller = PersistentTabController(
    initialIndex: 0,
  );

  List<CustomNavBarScreen> _buildScreens() {
    return const [
      CustomNavBarScreen(screen: HomeTab()),
      CustomNavBarScreen(screen: MarketTab()),
      CustomNavBarScreen(screen: TradeTab()),
      CustomNavBarScreen(screen: ProfileTab()),
    ];
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return PersistentTabView.custom(
      context,
      controller: _controller,
      screens: _buildScreens(),
      navBarHeight: 80,
      itemCount: 4,
      backgroundColor: Colors.transparent,
      customWidget: CustomNavBarWidget(
        selectedIndex: _controller.index,
        onItemSelected: (index) {
          setState(() {
            _controller.index = index;
          });
        },
      ),
    );
  }
}

class MainPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _MainPageState();
  }
}
