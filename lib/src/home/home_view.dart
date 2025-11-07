import 'package:flutter/material.dart';
import '../widgets/bottom_navbar.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  static const routeName = '/home';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: false,
        floatingActionButton: FloatingActionButton(
          heroTag: UniqueKey(),
          onPressed: () => '',
          child: const Icon(Icons.people),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        appBar: AppBar(title: const Text('Ana Sayfa')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
                child: ListTile(
                  leading: const Icon(Icons.account_circle, size: 40),
                  title: const Text('Profil Kartı'),
                  subtitle:
                      const Text('Kullanıcı bilgileri burada yer alacak.'),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Profil Kartına tıklandı!')),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
                child: ListTile(
                  leading: const Icon(Icons.settings, size: 40),
                  title: const Text('Ayarlar Kartı'),
                  subtitle: const Text('Uygulama ayarlarına git.'),
                  onTap: () {
                    Navigator.pushNamed(context, '/settings');
                  },
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: const BottomNavbar(index: 1));
  }
}
