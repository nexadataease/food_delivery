import 'package:bwari/shared/widgets/circular_loader.dart';
import 'package:flutter/material.dart';

class AppScaffold extends StatelessWidget {
  final Widget body;
  final Widget? bottomNavigation;
  final Color? backgroundColor;
  final bool? resizeToAvoidBottomInset;

  final bool? isBusy;
  final PreferredSizeWidget? appbar;
  final Widget? floatingActionButton;

  const AppScaffold(
      {super.key,
      required this.body,
      this.bottomNavigation,
      this.isBusy,
      this.appbar,
      this.floatingActionButton,
      this.backgroundColor,
      this.resizeToAvoidBottomInset});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Stack(
        children: [
          Scaffold(
            resizeToAvoidBottomInset: resizeToAvoidBottomInset,
            backgroundColor: backgroundColor ?? Colors.white,
            appBar: appbar,
            bottomNavigationBar: bottomNavigation,
            extendBodyBehindAppBar: true,
            body: SafeArea(
              child: body,
            ),
            floatingActionButton: floatingActionButton,
          ),
          if (isBusy == true)
            const Positioned.fill(
              child: CustomLoader(),
            ),
        ],
      ),
    );
  }
}
