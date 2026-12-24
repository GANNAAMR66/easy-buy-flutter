import 'package:flutter/material.dart';
import 'features/auth/app_colors.dart';
import 'features/auth/auth_remote_datasource.dart';
import 'features/auth/dio_client.dart';
import 'features/auth/sign_in_screen.dart';
import 'features/auth/token_storage.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final tokenStorage = TokenStorage();
  final dioClient = DioClient(tokenStorage);
  final authDataSource = AuthRemoteDataSource(dioClient.dio, tokenStorage);

  runApp(KovaApp(authDataSource: authDataSource));
}

class KovaApp extends StatelessWidget {
  final AuthRemoteDataSource authDataSource;

  const KovaApp({super.key, required this.authDataSource});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KOVA',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryRed,
          primary: AppColors.primaryRed,
        ),
      ),
      home: SignInScreen(authDataSource: authDataSource),
    );
  }
}