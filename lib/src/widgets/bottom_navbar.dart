import 'package:flutter/material.dart';

class BottomNavbar extends StatefulWidget {
  final int index;

  const BottomNavbar({Key? key, required this.index}) : super(key: key);

  @override
  State<BottomNavbar> createState() => _BottomNavbarState();
}

class _BottomNavbarState extends State<BottomNavbar> {
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    driverBottomNavbar() {
      return BottomAppBar(
        notchMargin: 5,
        color: Colors.blue,
        shape: const CircularNotchedRectangle(),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            IconButton(
              padding: EdgeInsets.only(left: 20),
              icon: const Icon(Icons.home, color: Colors.white),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(
                Icons.search,
                color: Colors.white,
              ),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(
                Icons.done_outline_outlined,
                color: Colors.white,
              ),
              onPressed: () {},
            ),
            IconButton(
              padding: const EdgeInsets.only(right: 20),
              icon: const Icon(Icons.logout, color: Colors.white),
              onPressed: () {},
            )
          ],
        ),
      );
    }

    return driverBottomNavbar();
  }
}
