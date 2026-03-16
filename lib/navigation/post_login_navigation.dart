import 'package:flutter/material.dart';

import 'presence_page_route.dart';
import '../screens/family_bridge_screen.dart';
import '../screens/health_overview_screen.dart';
import '../screens/memory_vault_screen.dart';
import '../screens/morning_check_in_screen.dart';
import '../widgets/post_login_bottom_nav.dart';

Widget buildPostLoginScreen(PostLoginTab tab) {
  switch (tab) {
    case PostLoginTab.home:
      return const MorningCheckInScreen();
    case PostLoginTab.health:
      return const HealthOverviewScreen();
    case PostLoginTab.memory:
      return const MemoryVaultScreen();
    case PostLoginTab.family:
      return const FamilyBridgeScreen();
  }
}

void navigateToPostLoginTab(BuildContext context, PostLoginTab tab) {
  Navigator.of(context).pushReplacement(
    PresencePageRoute<void>(child: buildPostLoginScreen(tab)),
  );
}
