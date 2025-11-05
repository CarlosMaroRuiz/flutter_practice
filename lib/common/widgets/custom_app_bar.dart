import 'package:flutter/material.dart';
import 'package:studyflow/common/extensions/responsive_extension.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final Color? titleColor;
  final double elevation;

  const CustomAppBar({
    Key? key,
    required this.title,
    this.showBackButton = false,
    this.onBackPressed,
    this.actions,
    this.backgroundColor,
    this.titleColor,
    this.elevation = 0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    
    return AppBar(
      title: Text(
        title,
        style: TextStyle(
          fontSize: context.responsiveFontSize(18, 22, 26),
          fontWeight: FontWeight.w600,
          color: titleColor,
        ),
      ),
      backgroundColor: backgroundColor ?? Theme.of(context).appBarTheme.backgroundColor,
      elevation: elevation,
      centerTitle: false,
      leading: showBackButton
          ? IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
            )
          : null,
      actions: actions != null
          ? [
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 8 : 16,
                ),
                child: Row(
                  children: actions!,
                ),
              ),
            ]
          : null,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}