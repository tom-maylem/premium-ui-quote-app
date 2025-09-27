import 'package:flutter/material.dart';
import 'dart:math' as math;

class MoodCards extends StatefulWidget {
  final Function(String mood) onMoodSelected;
  final String? selectedMood;

  const MoodCards({
    super.key,
    required this.onMoodSelected,
    this.selectedMood,
  });

  @override
  State<MoodCards> createState() => _MoodCardsState();
}

class _MoodCardsState extends State<MoodCards>
    with TickerProviderStateMixin {
  late AnimationController _floatingController;
  late AnimationController _pulseController;
  late List<AnimationController> _cardControllers;
  late List<Animation<double>> _cardAnimations;
  
  String? _selectedMood;
  int? _hoveredIndex;

  final List<MoodItem> _moods = [
    MoodItem(
      emoji: '😂',
      label: 'Rire',
      color: const Color(0xFFFFD700),
      gradient: [const Color(0xFFFFD700), const Color(0xFFFFA500)],
      description: 'Besoin de sourire ?',
      subtitle: 'Citations drôles et légères',
    ),
    MoodItem(
      emoji: '🧘‍♀️',
      label: 'Méditation',
      color: const Color(0xFF9C27B0),
      gradient: [const Color(0xFF9C27B0), const Color(0xFF673AB7)],
      description: 'Moment de paix ?',
      subtitle: 'Citations zen et apaisantes',
    ),
    MoodItem(
      emoji: '💪',
      label: 'Motivation',
      color: const Color(0xFFFF5722),
      gradient: [const Color(0xFFFF5722), const Color(0xFFE91E63)],
      description: 'Besoin d\'énergie ?',
      subtitle: 'Citations inspirantes',
    ),
    MoodItem(
      emoji: '❤️',
      label: 'Amour',
      color: const Color(0xFFE91E63),
      gradient: [const Color(0xFFE91E63), const Color(0xFFAD1457)],
      description: 'Cœur qui bat ?',
      subtitle: 'Citations romantiques',
    ),
    MoodItem(
      emoji: '🌟',
      label: 'Inspiration',
      color: const Color(0xFF2196F3),
      gradient: [const Color(0xFF2196F3), const Color(0xFF1976D2)],
      description: 'Étincelle créative ?',
      subtitle: 'Citations motivantes',
    ),
    MoodItem(
      emoji: '🕊️',
      label: 'Sérénité',
      color: const Color(0xFF4CAF50),
      gradient: [const Color(0xFF4CAF50), const Color(0xFF388E3C)],
      description: 'Besoin de calme ?',
      subtitle: 'Citations apaisantes',
    ),
  ];

  @override
  void initState() {
    super.initState();
    
    // Initialiser avec le mood sélectionné passé en paramètre
    _selectedMood = widget.selectedMood;
    
    _floatingController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();
    
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _cardControllers = List.generate(
      _moods.length,
      (index) => AnimationController(
        duration: Duration(milliseconds: 600 + (index * 100)),
        vsync: this,
      ),
    );

    _cardAnimations = _cardControllers.map((controller) {
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: controller, curve: Curves.elasticOut),
      );
    }).toList();

    // Start staggered animations
    _startStaggeredAnimations();
  }

  void _startStaggeredAnimations() async {
    for (int i = 0; i < _cardControllers.length; i++) {
      await Future.delayed(Duration(milliseconds: i * 150));
      if (mounted) {
        _cardControllers[i].forward();
      }
    }
  }

  @override
  void dispose() {
    _floatingController.dispose();
    _pulseController.dispose();
    for (var controller in _cardControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // Header with animated title
          AnimatedBuilder(
            animation: _pulseController,
            builder: (context, child) {
              return Transform.scale(
                scale: 1.0 + (_pulseController.value * 0.05),
                child: Column(
                  children: [
                    Text(
                      '✨ Comment vous sentez-vous ? ✨',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Choisissez votre état d\'esprit du moment',
                      style: TextStyle(
                        fontSize: 14,
                        color: isDark ? Colors.white70 : Colors.black54,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            },
          ),
          
          const SizedBox(height: 30),
          
          // Mood cards grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.85,
            ),
            itemCount: _moods.length,
            itemBuilder: (context, index) {
              return AnimatedBuilder(
                animation: _cardAnimations[index],
                builder: (context, child) {
                  return Transform.scale(
                    scale: _cardAnimations[index].value,
                    child: Transform.rotate(
                      angle: (1 - _cardAnimations[index].value) * 0.1,
                      child: _MoodCard(
                        mood: _moods[index],
                        isSelected: _selectedMood == _moods[index].label,
                        isHovered: _hoveredIndex == index,
                        floatingAnimation: _floatingController,
                        onTap: () => _selectMood(_moods[index], index),
                        onHover: (isHovered) {
                          setState(() {
                            _hoveredIndex = isHovered ? index : null;
                          });
                        },
                      ),
                    ),
                  );
                },
              );
            },
          ),
          
          const SizedBox(height: 20),
          
          // Selected mood indicator
          if (_selectedMood != null)
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: _moods
                      .firstWhere((m) => m.label == _selectedMood)
                      .gradient,
                ),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: _moods
                        .firstWhere((m) => m.label == _selectedMood)
                        .color
                        .withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _moods.firstWhere((m) => m.label == _selectedMood).emoji,
                    style: const TextStyle(fontSize: 20),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Mode ${_selectedMood} activé !',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  void _selectMood(MoodItem mood, int index) {
    setState(() {
      _selectedMood = mood.label;
    });
    
    // Animate the selected card
    _cardControllers[index].reverse().then((_) {
      _cardControllers[index].forward();
    });
    
    // Trigger haptic feedback
    // HapticFeedback.lightImpact();
    
    widget.onMoodSelected(mood.label);
  }
}

class _MoodCard extends StatelessWidget {
  final MoodItem mood;
  final bool isSelected;
  final bool isHovered;
  final Animation<double> floatingAnimation;
  final VoidCallback onTap;
  final Function(bool) onHover;

  const _MoodCard({
    required this.mood,
    required this.isSelected,
    required this.isHovered,
    required this.floatingAnimation,
    required this.onTap,
    required this.onHover,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => onHover(true),
      onExit: (_) => onHover(false),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedBuilder(
          animation: floatingAnimation,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(
                0,
                math.sin(floatingAnimation.value * 2 * math.pi) * 3,
              ),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                transform: Matrix4.identity()
                  ..scale(isSelected ? 1.05 : isHovered ? 1.02 : 1.0),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: isSelected || isHovered
                        ? mood.gradient
                        : [
                            mood.gradient[0].withOpacity(0.7),
                            mood.gradient[1].withOpacity(0.7),
                          ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: mood.color.withOpacity(isSelected ? 0.4 : 0.2),
                      blurRadius: isSelected ? 20 : 10,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Emoji with glow effect
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.2),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: Colors.white.withOpacity(0.5),
                                    blurRadius: 15,
                                    spreadRadius: 2,
                                  ),
                                ]
                              : null,
                        ),
                        child: Center(
                          child: Text(
                            mood.emoji,
                            style: TextStyle(
                              fontSize: isSelected ? 28 : 24,
                            ),
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 12),
                      
                      // Label
                      Text(
                        mood.label,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      
                      const SizedBox(height: 4),
                      
                      // Description
                      Text(
                        mood.description,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      
                      const SizedBox(height: 2),
                      
                      // Subtitle
                      Text(
                        mood.subtitle,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 10,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class MoodItem {
  final String emoji;
  final String label;
  final Color color;
  final List<Color> gradient;
  final String description;
  final String subtitle;

  MoodItem({
    required this.emoji,
    required this.label,
    required this.color,
    required this.gradient,
    required this.description,
    required this.subtitle,
  });
}
