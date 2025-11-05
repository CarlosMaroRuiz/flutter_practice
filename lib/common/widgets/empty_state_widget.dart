import 'package:flutter/material.dart';
import 'package:studyflow/common/extensions/responsive_extension.dart';

class EmptyStateWidget extends StatelessWidget {
  final String title;
  final String message;
  final IconData icon;
  final VoidCallback? onAction;
  final String? actionLabel;

  const EmptyStateWidget({
    Key? key,
    required this.title,
    required this.message,
    this.icon = Icons.inbox_outlined,
    this.onAction,
    this.actionLabel,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final iconSize = context.responsiveFontSize(64, 88, 120);

    return Center(
      child: SingleChildScrollView(
        child: Padding(
          padding: context.responsivePadding,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: iconSize,
                color: Theme.of(context).colorScheme.outline,
              ),
              SizedBox(height: context.responsiveFontSize(12, 20, 28)),
              Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontSize: context.responsiveFontSize(18, 22, 26),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: context.responsiveFontSize(8, 12, 16)),
              Text(
                message,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: context.responsiveFontSize(12, 14, 16),
                ),
                textAlign: TextAlign.center,
              ),
              if (onAction != null && actionLabel != null) ...[
                SizedBox(height: context.responsiveFontSize(16, 24, 32)),
                SizedBox(
                  width: isMobile ? double.infinity : 220,
                  child: ElevatedButton.icon(
                    onPressed: onAction,
                    icon: const Icon(Icons.add),
                    label: Text(actionLabel!),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}