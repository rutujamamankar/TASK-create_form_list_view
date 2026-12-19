import 'package:flutter/material.dart';
import 'screens/form_screen.dart';
import 'screens/list_screen.dart';
import 'theme/app_theme.dart';
void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const BankVaultApp());
}
class BankVaultApp extends StatelessWidget {
  const BankVaultApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BankVault',
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const FormScreen(),
        '/list': (context) => const ListScreen(),
      },
    );
  }
}