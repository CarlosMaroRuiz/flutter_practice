import 'package:flutter/material.dart';
import 'package:studyflow/common/extensions/responsive_extension.dart';
import 'package:studyflow/features/flashcards/domain/entities/flashcard.dart';
import 'flashcard_item.dart';

class FlashcardList extends StatelessWidget {
  final List<Flashcard> flashcards;
  final Function(Flashcard) onFlashcardTap;
  final Function(Flashcard) onDeleteFlashcard;
  final Function(Flashcard) onEditFlashcard;

  const FlashcardList({
    Key? key,
    required this.flashcards,
    required this.onFlashcardTap,
    required this.onDeleteFlashcard,
    required this.onEditFlashcard,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: context.responsivePadding,
      itemCount: flashcards.length,
      itemBuilder: (context, index) {
        final flashcard = flashcards[index];
        return FlashcardItem(
          flashcard: flashcard,
          onTap: () => onFlashcardTap(flashcard),
          onDeletePressed: () => onDeleteFlashcard(flashcard),
          onEditPressed: () => onEditFlashcard(flashcard),
        );
      },
    );
  }
}