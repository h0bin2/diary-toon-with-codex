import 'package:flutter/material.dart';

import '../../core/contracts/api_client.dart';
import '../../core/contracts/ui_state.dart';
import '../../core/navigation/app_router.dart';
import '../../shared/widgets/contract_state_banner.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key, required this.apiClient});

  final DiaryToonApiClient apiClient;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  RequestUiState state = RequestUiState.idle;

  Future<void> _login() async {
    setState(() => state = RequestUiState.loading);
    await widget.apiClient.login(provider: 'email', email: 'demo@demo.com', password: 'password');
    if (!mounted) return;
    setState(() => state = RequestUiState.success);
    Navigator.pushReplacementNamed(context, AppRoutes.diary);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Auth')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('MVP: email/password + social entry'),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: _login, child: const Text('Login (Email)')),
            OutlinedButton(onPressed: _login, child: const Text('Continue with Apple')),
            OutlinedButton(onPressed: _login, child: const Text('Continue with Google')),
            const SizedBox(height: 16),
            ContractStateBanner(state: state),
          ],
        ),
      ),
    );
  }
}
