import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/app_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.watch<AppState>();

    return Scaffold(
      backgroundColor: c.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(26, 24, 26, 26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: state.goLogin,
                icon: Icon(Icons.chevron_left, size: 26, color: c.ink),
              ),
              const SizedBox(height: 12),
              Text(
                'Create your account',
                style: headFont(size: 26, color: c.ink),
              ),
              const SizedBox(height: 6),
              Text(
                'Takes less than a minute.',
                style: bodyFont(size: 15, color: c.sub),
              ),
              const SizedBox(height: 28),
              LabeledField(
                label: 'Name',
                child: TextField(
                  decoration: const InputDecoration(hintText: 'Priya Sharma'),
                  onChanged: (v) => state.authName = v,
                ),
              ),
              LabeledField(
                label: 'Email',
                child: TextField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(hintText: 'you@email.com'),
                  onChanged: (v) => state.authEmail = v,
                ),
              ),
              LabeledField(
                label: 'Password',
                child: TextField(
                  obscureText: true,
                  decoration: const InputDecoration(
                    hintText: 'At least 8 characters',
                  ),
                  onChanged: (v) => state.authPassword = v,
                ),
              ),
              const SizedBox(height: 6),
              PrimaryButton(label: 'Continue', onPressed: state.goOnboarding),
              const SizedBox(height: 20),
              Center(
                child: Wrap(
                  children: [
                    Text(
                      'Already have an account? ',
                      style: bodyFont(size: 14, color: c.sub),
                    ),
                    GestureDetector(
                      onTap: state.goLogin,
                      child: Text(
                        'Log in',
                        style: bodyFont(
                          size: 14,
                          weight: FontWeight.w600,
                          color: c.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
