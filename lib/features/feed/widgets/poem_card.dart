import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../model/poem.dart';
import '../view/poem_detail_screen.dart';

class PoemCard extends StatelessWidget {
  const PoemCard({
    required this.poem,
    required this.onLikePressed,
    super.key,
  });

  final Poem poem;
  final VoidCallback onLikePressed;

  @override
  Widget build(BuildContext context) {
    final accent = Color(poem.accentColor);

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Material(
          color: const Color(0xFF1A1A1A),
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PoemDetailScreen(poem: poem),
                ),
              );
            },
            splashColor: accent.withOpacity(0.08),
            highlightColor: accent.withOpacity(0.04),
            child: Stack(
              children: [
                // subtle accent line (refined)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(height: 2, color: accent.withOpacity(0.7)),
                ),

                Positioned(
                  top: -60,
                  right: -60,
                  child: _SoftAccentGlow(color: accent),
                ),

                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Title + Author + Like
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  poem.title,
                                  style: GoogleFonts.playfairDisplay(
                                    fontSize: 23,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                    height: 1.2,
                                    letterSpacing: -0.3,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'by ${poem.author}',
                                  style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: accent,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          _AnimatedLikeButton(
                            isLiked: poem.isLiked,
                            onPressed: onLikePressed,
                            accent: accent,
                          ),
                        ],
                      ),

                      const SizedBox(height: 18),

                      /// Body
                      Text(
                        poem.body,
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFFBFBFBF),
                          height: 1.7,
                          letterSpacing: 0.2,
                        ),
                      ),

                      const SizedBox(height: 18),

                      /// Footer
                      Row(
                        children: [
                          const Icon(
                            Icons.menu_book_rounded,
                            color: Color(0xFF808080),
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            poem.readTime,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF9A9A9A),
                            ),
                          ),
                          const Spacer(),
                          AnimatedOpacity(
                            duration:
                            const Duration(milliseconds: 200),
                            opacity: poem.isLiked ? 1 : 0.6,
                            child: Text(
                              poem.isLiked ? 'Saved' : 'Tap to save',
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: poem.isLiked
                                    ? accent
                                    : const Color(0xFF9A9A9A),
                                letterSpacing: 0.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AnimatedLikeButton extends StatelessWidget {
  const _AnimatedLikeButton({
    required this.isLiked,
    required this.onPressed,
    required this.accent,
  });

  final bool isLiked;
  final VoidCallback onPressed;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      tween: Tween<double>(begin: 1, end: isLiked ? 1.08 : 1),
      builder: (context, scale, child) {
        return Transform.scale(scale: scale, child: child);
      },
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: isLiked
              ? accent.withOpacity(0.12)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.white.withOpacity(0.08),
          ),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(12),
            splashColor: accent.withOpacity(0.15),
            highlightColor: accent.withOpacity(0.08),
            child: Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 180),
                transitionBuilder: (child, animation) {
                  return ScaleTransition(
                    scale: animation,
                    child: child,
                  );
                },
                child: Icon(
                  isLiked
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  key: ValueKey(isLiked),
                  color: isLiked
                      ? accent
                      : const Color(0xFFCCCCCC),
                  size: 20,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SoftAccentGlow extends StatelessWidget {
  const _SoftAccentGlow({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      width: 120,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color.withOpacity(0.10),
            color.withOpacity(0.04),
            Colors.transparent,
          ],
        ),
      ),
    );
  }
}