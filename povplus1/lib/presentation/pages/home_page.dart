import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:heroicons/heroicons.dart';
import 'package:povplus1/core/theme/app_theme.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/entities/quote.dart';

class HomePage extends StatefulWidget {
  final String? selectedMood;

  const HomePage({super.key, this.selectedMood});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late List<Quote> quotes;
  int currentQuoteIndex = 0;
  int currentDay = 127;
  int totalDays = 365;

  @override
  void initState() {
    super.initState();
    _initializeQuotes();
  }

  void _initializeQuotes() {
    List<Quote> allQuotes = AppConstants.sampleQuotes.asMap().entries.map((
      entry,
    ) {
      final index = entry.key;
      final quoteData = entry.value;

      return Quote(
        id: 'quote_$index',
        text: quoteData['text']!,
        author: quoteData['author']!,
        category: quoteData['category']!,
        country: quoteData['country'],
        createdAt: DateTime.now().subtract(Duration(days: index)),
        likesCount: (index + 1) * 10, // Compteur de likes par défaut
      );
    }).toList();

    // Filtrer selon le mood sélectionné si disponible
    if (widget.selectedMood != null) {
      quotes = _filterQuotesByMood(allQuotes, widget.selectedMood!);
    } else {
      quotes = allQuotes;
    }
  }

  List<Quote> _filterQuotesByMood(List<Quote> allQuotes, String mood) {
    // Mapping des moods vers les catégories correspondantes
    Map<String, List<String>> moodToCategories = {
      'Rire': ['Amour', 'Sagesse'], // Citations légères et amusantes
      'Méditation': ['Sagesse', 'Paix'], // Citations zen et apaisantes
      'Motivation': ['Force', 'Sagesse'], // Citations inspirantes
      'Amour': ['Amour'], // Citations d'amour
      'Inspiration': ['Sagesse', 'Force'], // Citations inspirantes
      'Sérénité': ['Paix', 'Sagesse'], // Citations apaisantes
    };

    List<String> targetCategories = moodToCategories[mood] ?? ['Sagesse'];

    List<Quote> filteredQuotes = allQuotes.where((quote) {
      return targetCategories.contains(quote.category);
    }).toList();

    // Si aucune citation trouvée, retourner toutes les citations
    return filteredQuotes.isNotEmpty ? filteredQuotes : allQuotes;
  }

  void _nextQuote() {
    setState(() {
      currentQuoteIndex = (currentQuoteIndex + 1) % quotes.length;
      currentDay = currentDay < totalDays ? currentDay + 1 : 1;
    });
  }

  void _toggleLike() {
    setState(() {
      quotes[currentQuoteIndex] = quotes[currentQuoteIndex].copyWith(
        isLiked: !quotes[currentQuoteIndex].isLiked,
        likesCount: quotes[currentQuoteIndex].isLiked
            ? quotes[currentQuoteIndex].likesCount - 1
            : quotes[currentQuoteIndex].likesCount + 1,
      );
    });
  }

  void _toggleSave() {
    setState(() {
      quotes[currentQuoteIndex] = quotes[currentQuoteIndex].copyWith(
        isSaved: !quotes[currentQuoteIndex].isSaved,
      );
    });

    // Afficher un message de confirmation
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? AppTheme.backgroundColor
            : AppTheme.primaryColor,
        content: Text(
          quotes[currentQuoteIndex].isSaved
              ? 'Citation sauvegardée'
              : 'Citation supprimée des favoris',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _handleShare() {
    final currentQuote = quotes[currentQuoteIndex];
    Clipboard.setData(
      ClipboardData(text: '"${currentQuote.text}"\n\n- ${currentQuote.author}'),
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Citation copiée dans le presse-papiers'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentQuote = quotes[currentQuoteIndex];

    return Scaffold(
      backgroundColor: isDark ? AppTheme.cardColor : AppTheme.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            children: [
              // Top bar with day counter and settings
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (widget.selectedMood != null)
                            Container(
                              margin: const EdgeInsets.only(top: 2),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFE2C55).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: const Color(
                                    0xFFFE2C55,
                                  ).withOpacity(0.3),
                                  width: 1,
                                ),
                              ),
                              child: Text(
                                'Mode: ${widget.selectedMood}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFFFE2C55),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                  IconButton(
                    icon: HeroIcon(
                      HeroIcons.cog6Tooth,
                      style: HeroIconStyle.outline,
                      color: AppTheme.authorColor,
                      size: 24,
                    ),
                    onPressed: () {
                      Navigator.pushNamed(context, '/settings');
                    },
                  ),
                ],
              ),

              // Quote content (tap anywhere here for next)
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _nextQuote,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.format_quote,
                        color: isDark
                            ? AppTheme.backgroundColor
                            : AppTheme.primaryColor,
                        size: 30,
                      ),
                      const SizedBox(height: 24),

                      Flexible(
                        child: Text(
                          currentQuote.text,
                          style: TextStyle(
                            color: isDark
                                ? AppTheme.backgroundColor
                                : AppTheme.primaryColor,
                            fontSize: 24,
                            fontWeight: FontWeight.w400,
                            height: 1.4,
                          ),
                          textAlign: TextAlign.left,
                        ),
                      ),
                      const SizedBox(height: 32),

                      Text(
                        currentQuote.author.isEmpty
                            ? 'Anonyme'
                            : currentQuote.author,
                        style: TextStyle(
                          color: AppTheme.authorColor,
                          fontSize: 16,
                          fontWeight: FontWeight.w300,
                        ),
                      ),

                      if (currentQuote.country != null &&
                          currentQuote.country!.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              size: 14,
                              color: AppTheme.authorColor,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              currentQuote.country!,
                              style: TextStyle(
                                color: AppTheme.authorColor,
                                fontSize: 14,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              // Bottom actions
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Tap pour continuer',
                    style: TextStyle(color: AppTheme.authorColor, fontSize: 14),
                  ),
                  Row(
                    children: [
                      // Like button
                      GestureDetector(
                        onTap: _toggleLike,
                        child: Row(
                          children: [
                            HeroIcon(
                              currentQuote.isLiked
                                  ? HeroIcons.heart
                                  : HeroIcons.heart,
                              style: currentQuote.isLiked
                                  ? HeroIconStyle.solid
                                  : HeroIconStyle.outline,
                              color: currentQuote.isLiked
                                  ? Colors.red
                                  : AppTheme.authorColor,
                              size: 24,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              currentQuote.likesCount.toString(),
                              style: TextStyle(
                                color: AppTheme.authorColor,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),

                      // Save button
                      GestureDetector(
                        onTap: _toggleSave,
                        child: HeroIcon(
                          HeroIcons.arrowDownTray,
                          style: currentQuote.isSaved
                              ? HeroIconStyle.solid
                              : HeroIconStyle.outline,
                          color: currentQuote.isSaved
                              ? Colors.blue
                              : AppTheme.authorColor,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 16),

                      // Share button
                      GestureDetector(
                        onTap: _handleShare,
                        child: HeroIcon(
                          HeroIcons.share,
                          style: HeroIconStyle.outline,
                          color: AppTheme.authorColor,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
