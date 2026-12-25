import 'dart:async' show FutureOr;

import 'package:easyviewer/l10n/app_localizations.dart' show AppLocalizations;
import 'package:fluikit/dialogs.dart' show FluiConfirmDialog;
import 'package:material_ui/material_ui.dart'
    show GlobalKey, NavigatorState, Size;
import 'package:window_manager/window_manager.dart'
    show SizeToNative, WindowCloseRequestedEvent, WindowManager;

void configureWindow({
  required String title,
  required double width,
  required double height,
  required double minWidth,
  required double minHeight,
  bool animate = false,
}) {
  final window = WindowManager.instance.getCurrent()!;

  window.title = title;
  window.setSize(Size(width, height).toNative(), animate);
  window.minimumSize = Size(minWidth, minHeight).toNative();
  window.center();
  window.show();
}

void configureWindowCloseGuard({
  required GlobalKey<NavigatorState> navigatorKey,
  FutureOr<void> Function()? onClose,
}) {
  final window = WindowManager.instance.getCurrent()!;

  window.addListener((event) async {
    if (event is! WindowCloseRequestedEvent) return;

    final context = navigatorKey.currentContext;

    if (context == null) return;

    final l10n = AppLocalizations.of(context)!;

    final shouldClose = await FluiConfirmDialog.show(
      context,
      title: l10n.exit_confirmation_title,
      content: AppLocalizations.of(context)!.exit_confirmation_body,
      confirmText: l10n.yes_option,
      onConfirmed: onClose,
    );

    if (shouldClose != true) event.request.cancel();
  });
}
