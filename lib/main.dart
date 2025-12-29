import 'package:flutter/material.dart';
import 'package:flutter_application_2/login.dart';
import 'package:flutter_application_2/services/supabase_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    print('🔄 Menginisialisasi Supabase...');
    await SupabaseService.initialize();
    print('✅ Supabase berhasil diinisialisasi');
    print('🌐 URL: ${SupabaseService.supabaseUrl}');
    print('👤 User saat ini: ${SupabaseService.getCurrentUser()?.email ?? "Tidak ada user"}');
  } catch (e) {
    print('❌ Error saat inisialisasi Supabase: $e');
    print(StackTrace.current);
  }

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    _debugSupabaseConnection();
  }

  void _debugSupabaseConnection() async {
    try {
      print('\n📡 Debug Supabase Connection:');
      print('=====================================');

      final user = SupabaseService.getCurrentUser();
      print('👤 Auth user: ${user?.email ?? "Tidak ada user"}');

      print('\n🔍 Testing fetch products...');
      final products = await SupabaseService.getProducts();

      print('✅ Products fetched: ${products.length}');
      if (products.isNotEmpty) {
        print('📦 Sample: ${products.first}');
      }

      print('=====================================\n');
    } catch (e) {
      print('❌ Debug Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
