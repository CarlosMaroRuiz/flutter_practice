import 'package:flutter/material.dart';
import 'package:studyflow/common/extensions/responsive_extension.dart';
import 'package:studyflow/features/flashcards/domain/entities/flashcard.dart';

class FlashcardFlip extends StatefulWidget {
  final Flashcard flashcard;
  final bool isFlipped;
  final VoidCallback onFlip;

  const FlashcardFlip({
    Key? key,
    required this.flashcard,
    required this.isFlipped,
    required this.onFlip,
  }) : super(key: key);

  @override
  State<FlashcardFlip> createState() => _FlashcardFlipState();
}

class _FlashcardFlipState extends State<FlashcardFlip>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void didUpdateWidget(FlashcardFlip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isFlipped != oldWidget.isFlipped) {
      if (widget.isFlipped) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onFlip,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          final angle = _animation.value * 3.14159265359;
          final isBack = _animation.value > 0.5;

          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(angle),
            child: Container(
              width: double.infinity,
              constraints: BoxConstraints(
                minHeight: context.responsiveWidth(280, 320, 380),
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: widget.isFlipped
                      ? [Colors.purple.shade400, Colors.purple.shade600]
                      : [Colors.blue.shade400, Colors.blue.shade600],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Stack(
                children: [
                  // Contenido
                  Center(
                    child: Padding(
                      padding:
                          EdgeInsets.all(context.responsiveFontSize(20, 28, 36)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Etiqueta ✅ CORREGIDA
                          Transform(
                            alignment: Alignment.center,
                            transform: isBack
                                ? (Matrix4.identity()..rotateY(3.14159265359))
                                : Matrix4.identity(),
                            child: Text(
                              widget.isFlipped ? 'Respuesta' : 'Pregunta',
                              style: TextStyle(
                                fontSize:
                                    context.responsiveFontSize(12, 14, 16),
                                color: Colors.white70,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 1.5,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: context.responsiveFontSize(12, 16, 20),
                          ),

                          // Texto ✅ CORREGIDO: Sin double rotation
                          Transform(
                            alignment: Alignment.center,
                            transform: isBack
                                ? (Matrix4.identity()..rotateY(3.14159265359))
                                : Matrix4.identity(),
                            child: Text(
                              widget.isFlipped
                                  ? widget.flashcard.answer
                                  : widget.flashcard.question,
                              style: TextStyle(
                                fontSize:
                                    context.responsiveFontSize(18, 22, 26),
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                height: 1.5,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Icono de toque
                  Positioned(
                    bottom: context.responsiveFontSize(12, 16, 20),
                    right: context.responsiveFontSize(12, 16, 20),
                    child: Transform(
                      alignment: Alignment.center,
                      transform: isBack
                          ? (Matrix4.identity()..rotateY(3.14159265359))
                          : Matrix4.identity(),
                      child: Icon(
                        Icons.touch_app,
                        color: Colors.white.withOpacity(0.5),
                        size: context.responsiveFontSize(20, 24, 28),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}