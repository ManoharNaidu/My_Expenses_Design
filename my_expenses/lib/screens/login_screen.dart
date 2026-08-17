import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/app_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: c.primary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '₹',
                      style: headFont(size: 18, color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text('My Expenses', style: headFont(size: 17, color: c.ink)),
                ],
              ),
              const SizedBox(height: 40),
              Text('Welcome back', style: headFont(size: 26, color: c.ink)),
              const SizedBox(height: 6),
              Text(
                'Log in to see where your money went.',
                style: bodyFont(size: 15, color: c.sub),
              ),
              const SizedBox(height: 28),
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
                  obscureText: !state.showPw,
                  decoration: InputDecoration(
                    hintText: '••••••••',
                    suffixIcon: IconButton(
                      icon: Icon(
                        state.showPw
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        size: 18,
                        color: c.sub,
                      ),
                      onPressed: state.toggleShowPw,
                    ),
                  ),
                  onChanged: (v) => state.authPassword = v,
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Text(
                    'Forgot password?',
                    style: bodyFont(size: 13, color: c.primary),
                  ),
                ),
              ),
              PrimaryButton(label: 'Log in', onPressed: state.doLogin),
              const SizedBox(height: 20),
              Center(
                child: Wrap(
                  children: [
                    Text('New here? ', style: bodyFont(size: 14, color: c.sub)),
                    GestureDetector(
                      onTap: state.goSignup,
                      child: Text(
                        'Create account',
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
