import 'package:flutter/material.dart';

import '../navigation/presence_page_route.dart';
import '../screens/create_account_screen.dart';
import '../screens/login_screen.dart';
import '../screens/welcome_screen.dart';

class WelcomeFlow extends StatelessWidget {
  const WelcomeFlow({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WelcomeScreen(
        onGetStarted: () {
          Navigator.of(context).push(
            PresencePageRoute<void>(child: const CreateAccountScreen()),
          );
        },
        onLogin: () {
          Navigator.of(context).push(
            PresencePageRoute<void>(
              child: LoginScreen(onBack: () => Navigator.of(context).pop()),
            ),
          );
        },
      ),
    );
  }
}
