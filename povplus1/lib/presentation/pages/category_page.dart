import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/quote.dart';
import '../widgets/quote_card.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({Key? key}) : super(key: key);

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  late Category category;
  late List<Quote> quotes;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    category = ModalRoute.of(context)!.settings.arguments as Category;
    _loadQuotesForCategory();
  }

  void _loadQuotesForCategory() {
    // Filter quotes by category from sample data
    final filteredQuotes = AppConstants.sampleQuotes
        .where((quoteData) => quoteData['category'] == category.name)
        .toList();

    quotes = filteredQuotes.asMap().entries.map((entry) {
      final index = entry.key;
      final quoteData = entry.value;
      
      return Quote(
        id: '${category.id}_quote_$index',
        text: quoteData['text']!,
        author: quoteData['author']!,
        category: quoteData['category']!,
        country: quoteData['country'],
        createdAt: DateTime.now().subtract(Duration(days: index)),
        likesCount: (index + 1) * 5, // Compteur de likes par défaut
      );
    }).toList();

    // Add some mock quotes if the category has few quotes
    if (quotes.length < 3) {
      quotes.addAll([
        Quote(
          id: '${category.id}_mock_1',
          text: 'Une citation inspirante de ${category.name.toLowerCase()}',
          author: 'Auteur inspirant',
          category: category.name,
          createdAt: DateTime.now(),
          likesCount: 25,
        ),
        Quote(
          id: '${category.id}_mock_2',
          text:
              'La ${category.name.toLowerCase()} est une force puissante qui peut changer le monde',
          author: 'Sage anonyme',
          category: category.name,
          createdAt: DateTime.now().subtract(const Duration(hours: 1)),
          likesCount: 18,
        ),
      ]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(category.name), centerTitle: true),
      body: quotes.isEmpty
          ? const Center(
              child: Text(
                'Aucune citation disponible pour cette catégorie',
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 16),
              itemCount: quotes.length,
              itemBuilder: (context, index) {
                return QuoteCard(
                  quote: quotes[index],
                  onLike: () {
                    setState(() {
                      quotes[index] = quotes[index].copyWith(
                        isLiked: !quotes[index].isLiked,
                        likesCount: quotes[index].isLiked
                            ? quotes[index].likesCount - 1
                            : quotes[index].likesCount + 1,
                      );
                    });
                  },
                  onShare: () {
                    // Handle share analytics if needed
                  },
                );
              },
            ),
    );
  }
}
