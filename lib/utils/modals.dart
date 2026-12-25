import 'package:material_ui/material_ui.dart'
    show BuildContext, Dialog, SizedBox, showDialog;

import '/screens/settings_screen.dart' show SettingsScreen;

void showSettingsModal({required BuildContext context}) {
  showDialog(
    context: context,
    builder: (_) => const Dialog(
      child: SizedBox(width: 700, height: 547, child: SettingsScreen()),
    ),
  );
}
