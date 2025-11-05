import 'package:flutter/material.dart';
import 'package:studyflow/common/extensions/responsive_extension.dart';

class CustomErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  final IconData icon;

  const CustomErrorWidget({
    Key? key,
    required this.message,
    this.onRetry,
    this.icon = Icons.error_outline,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final iconSize = context.responsiveFontSize(48, 64, 80);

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
                color: Theme.of(context).colorScheme.error,
              ),
              SizedBox(height: context.responsiveFontSize(12, 20, 28)),
              Text(
                'Oops!',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontSize: context.responsiveFontSize(20, 24, 28),
                ),
              ),
              SizedBox(height: context.responsiveFontSize(8, 12, 16)),
              Text(
                message,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: context.responsiveFontSize(12, 14, 16),
                ),
              ),
              SizedBox(height: context.responsiveFontSize(16, 24, 32)),
              if (onRetry != null)
                SizedBox(
                  width: isMobile ? double.infinity : 200,
                  child: ElevatedButton.icon(
                    onPressed: onRetry,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reintentar'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}