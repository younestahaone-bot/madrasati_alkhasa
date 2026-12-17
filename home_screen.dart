import 'package:flutter/material.dart';
import '../data/sections_data.dart';
import '../theme/app_theme.dart';
import '../widgets/section_card.dart';
import '../widgets/stars_badge.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int starsCount = 5;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'مدرستي الخاصة',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        Text(
                          'اختر قسماً وتعلّم بمرح!',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textDark.withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ),
                    StarsBadge(stars: starsCount),
                  ],
                ),
                const SizedBox(height: 18),
                Expanded(
                  child: GridView.builder(
                    itemCount: appSections.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      childAspectRatio: 0.95,
                    ),
                    itemBuilder: (context, index) {
                      final section = appSections[index];
                      return SectionCard(
                        item: section,
                        onTap: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(builder: section.screenBuilder),
                          );
                          setState(() {
                            starsCount += 1;
                          });
                        },
                      );
                    },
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
