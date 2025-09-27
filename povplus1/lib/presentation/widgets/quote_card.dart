import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../domain/entities/quote.dart';

class QuoteCard extends StatefulWidget {
  final Quote quote;
  final VoidCallback? onLike;
  final VoidCallback? onShare;

  const QuoteCard({
    super.key,
    required this.quote,
    this.onLike,
    this.onShare,
  });

  @override
  State<QuoteCard> createState() => _QuoteCardState();
}

class _QuoteCardState extends State<QuoteCard> {
  bool isLiked = false;

  @override
  void initState() {
    super.initState();
    isLiked = widget.quote.isLiked;
  }

  void _handleLike() {
    setState(() {
      isLiked = !isLiked;
    });
    widget.onLike?.call();
  }

  void _handleShare() {
    Clipboard.setData(
      ClipboardData(text: '"${widget.quote.text}"\n\n- ${widget.quote.author}'),
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Citation copiée dans le presse-papiers'),
        duration: Duration(seconds: 2),
      ),
    );
    widget.onShare?.call();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.black,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Quote text
            Text(
              widget.quote.text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w400,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 16),

            // Author
            Text(
              widget.quote.author.isEmpty ? 'Anonyme' : widget.quote.author,
              style: TextStyle(
                color: Colors.grey[400],
                fontSize: 14,
                fontWeight: FontWeight.w300,
              ),
            ),

            // Country (if available)
            if (widget.quote.country != null &&
                widget.quote.country!.isNotEmpty) ...[
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(Icons.location_on, size: 12, color: Colors.grey[500]),
                  const SizedBox(width: 4),
                  Text(
                    widget.quote.country!,
                    style: TextStyle(
                      color: Colors.grey[500],
                      fontSize: 12,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 16),

            // Actions row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Like section with counter
                Row(
                  children: [
                    GestureDetector(
                      onTap: _handleLike,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isLiked ? Icons.favorite : Icons.favorite_border,
                              color: isLiked ? Colors.red : Colors.grey[400],
                              size: 20,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              widget.quote.likesCount.toString(),
                              style: TextStyle(
                                color: Colors.grey[400],
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                
                // Action buttons
                Row(
                  children: [
                    // Share button
                    GestureDetector(
                      onTap: _handleShare,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        child: Icon(
                          Icons.share,
                          color: Colors.grey[400],
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
