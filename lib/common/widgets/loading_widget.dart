import 'package:flutter/material.dart';
import 'package:studyflow/common/extensions/responsive_extension.dart';

class LoadingWidget extends StatelessWidget {
  final String? message;
  final double? size;
  final Color? color;

  const LoadingWidget({
    Key? key,
    this.message,
    this.size,
    this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final responsiveSize = size ?? context.responsiveFontSize(40, 60, 80);
    
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: responsiveSize,
            height: responsiveSize,
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(
                color ?? Theme.of(context).primaryColor,
              ),
              strokeWidth: context.isMobile ? 4 : 6,
            ),
          ),
          if (message != null) ...[
            SizedBox(height: context.responsiveFontSize(16, 24, 32)),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.responsiveFontSize(16, 24, 32),
              ),
              child: Text(
                message!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: context.responsiveFontSize(14, 16, 18),
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ],
      ),
    );
  }
}