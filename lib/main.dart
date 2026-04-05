import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/di/locator.dart';
import 'features/product/presentation/pages/product_list_page.dart';
import 'features/auth/data/domain/presentation/pages/login_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://lqoqaslfkjldtiiqdpep.supabase.co',
    anonKey: 'sb_publishable_HVdtc9mAPPFS8VBPMIO4UQ_JZqN5Ozr',
  );

  await setupLocator(); // Inisialisasi GetIt

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Toko Berkah',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const LoginPage(), // Ganti dengan sistem routing (GoRouter) nantinya
    );
  }
}