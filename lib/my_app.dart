import 'package:fleetgo_admin/presentation/providers/auth_provider.dart';
import 'package:fleetgo_admin/presentation/screens/auth/sign_in.dart';
import 'package:fleetgo_admin/presentation/screens/home/home_screen.dart';
import 'package:fleetgo_admin/resources/themes/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MyApp extends ConsumerWidget {
  const MyApp({super.key}); 

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authCheckAsync = ref.watch(authCheckProvider);   

    return MaterialApp(
      theme: TAppTheme.lightTheme,
      themeMode: ThemeMode.system, 
      darkTheme: TAppTheme.darkTheme,  
      debugShowCheckedModeBanner: false, 
      home: authCheckAsync.when(
        data: (isLoggedIn) {
          return isLoggedIn ? const HomeScreen() : const SignIn();
        }, 
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => const SignIn(),
      ), 
    ); 
  }  
}
  