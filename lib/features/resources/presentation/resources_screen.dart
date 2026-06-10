import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/glass_card.dart';

class ResourcesScreen extends StatelessWidget {
  const ResourcesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    // Latin maxims / terms data
    final Map<String, String> glossary = {
      'Actus Reus': 'The physical act or conduct that constitutes a crime, as opposed to the mental state (Mens Rea). Both must generally coexist to establish criminal liability.',
      'Mens Rea': 'The intention or knowledge of wrongdoing that constitutes part of a crime ("guilty mind"). A fundamental element in substantive criminal charges.',
      'Audi Alteram Partem': 'Latin for "hear the other side". A fundamental rule of natural justice stating that no person should be judged or condemned without a fair hearing.',
      'De Minimis Non Curat Lex': 'The law does not concern itself with trifles. Used to dismiss minor technical infractions that lack real substance or harm.',
      'Res Judicata': 'A matter that has been adjudicated by a competent court and may not be pursued further by the same parties.',
      'Ratio Decidendi': 'The legal principle or rationale upon which a court\'s decision is based, which creates a binding precedent for lower courts.',
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resource Desk'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                'Reference Library',
                style: textTheme.displayLarge?.copyWith(fontSize: 26),
              ),
              const SizedBox(height: 4),
              Text(
                'Access standard treatises, research databases, and fundamental legal glossary.',
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),

              // 1. Legal Glossary / Latin Maxims (Expandable cards)
              Row(
                children: [
                  Icon(
                    Icons.abc_rounded,
                    color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Essential Legal Maxims',
                    style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              
              ...glossary.entries.map((entry) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ExpansionTile(
                    iconColor: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                    title: Text(
                      entry.key,
                      style: textTheme.titleLarge?.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 12.0),
                        child: Text(
                          entry.value,
                          style: textTheme.bodyLarge?.copyWith(fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                );
              }),
              const Divider(height: 32),

              // 2. Recommended Reference Reading
              Row(
                children: [
                  Icon(
                    Icons.menu_book_outlined,
                    color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                    size: 22,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Standard Reference Manuals',
                    style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              
              GlassCard(
                child: Column(
                  children: [
                    _buildTextBookRow(
                      context,
                      'Introduction to the Constitution of India',
                      'Dr. D.D. Basu',
                      'The pre-eminent authority on constitutional structure and analysis in India.',
                    ),
                    const Divider(height: 20),
                    _buildTextBookRow(
                      context,
                      'Law of Criminal Procedure (R&D)',
                      'Ratanlal & Dhirajlal',
                      'The gold standard handbook detailing steps, investigations, and case laws under CrPC/BNSS.',
                    ),
                    const Divider(height: 20),
                    _buildTextBookRow(
                      context,
                      'The Law of Evidence',
                      'Batuk Lal',
                      'Outstanding analysis of relevancy, admissibility, and burden of proof standards.',
                    ),
                  ],
                ),
              ),
              const Divider(height: 32),

              // 3. Official Databases & Recommended Tools
              Row(
                children: [
                  Icon(
                    Icons.language_rounded,
                    color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                    size: 22,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Research Databases & Portals',
                    style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              ListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildWebLinkCard(
                    context,
                    'Indian Kanoon',
                    'Search engine for Indian Laws and Judgments. Highly functional query interface.',
                    'https://indiankanoon.org',
                  ),
                  const SizedBox(height: 12),
                  _buildWebLinkCard(
                    context,
                    'e-Courts Services Portal',
                    'Official national case information repository. Track active cases across district and high courts.',
                    'https://ecourts.gov.in',
                  ),
                  const SizedBox(height: 12),
                  _buildWebLinkCard(
                    context,
                    'Legislative Department India',
                    'Access raw Central Act gazette notifications (including full BNS, BNSS, BSA documents).',
                    'https://legislative.gov.in',
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextBookRow(BuildContext context, String title, String author, String description) {
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.bookmark_added_rounded,
          color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
          size: 20,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: textTheme.titleLarge?.copyWith(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              Text(
                'By $author',
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: textTheme.bodyMedium?.copyWith(fontSize: 13),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildWebLinkCard(BuildContext context, String title, String desc, String url) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    return GlassCard(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textTheme.titleLarge?.copyWith(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: textTheme.bodyMedium?.copyWith(fontSize: 13),
                ),
                const SizedBox(height: 6),
                Text(
                  url,
                  style: TextStyle(
                    fontSize: 11,
                    color: isDark ? AppColors.brassAccent.withOpacity(0.8) : AppColors.primaryBronze.withOpacity(0.8),
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Icon(
            Icons.open_in_new_rounded,
            size: 16,
            color: isDark ? Colors.white38 : Colors.black38,
          ),
        ],
      ),
    );
  }
}
