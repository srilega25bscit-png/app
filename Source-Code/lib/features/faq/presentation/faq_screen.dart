import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/responsive_layout.dart';
import '../../../core/widgets/section_header.dart';

enum FaqCategory {
  registration('Registration', Icons.app_registration_rounded),
  eligibility('Eligibility', Icons.verified_user_rounded),
  voterId('Voter ID', Icons.badge_rounded),
  documents('Documents', Icons.folder_copy_rounded),
  pollingDay('Polling Day', Icons.how_to_vote_rounded);

  const FaqCategory(this.label, this.icon);
  final String label;
  final IconData icon;
}

class FaqItem {
  const FaqItem({
    required this.question,
    required this.answer,
    required this.category,
  });

  final String question;
  final String answer;
  final FaqCategory category;

  bool matches(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return question.toLowerCase().contains(q) ||
        answer.toLowerCase().contains(q) ||
        category.label.toLowerCase().contains(q);
  }
}

const List<FaqItem> kFaqItems = [
  // Registration
  FaqItem(
    question: 'How do I register as a new voter?',
    answer:
        'Submit Form 6 online on voters.eci.gov.in or at your local electoral office with valid identity, age, and address proof plus a recent passport-size photograph.',
    category: FaqCategory.registration,
  ),
  FaqItem(
    question: 'How can I track my voter registration status?',
    answer:
        'Keep the acknowledgment reference number generated when you submit Form 6, then visit voters.eci.gov.in/home/track to check BLO verification progress.',
    category: FaqCategory.registration,
  ),
  FaqItem(
    question: 'Can I register in more than one constituency?',
    answer:
        'No. A citizen may only be enrolled in one constituency at a time. If you relocate, apply for transfer of entry using Form 8.',
    category: FaqCategory.registration,
  ),
  // Eligibility
  FaqItem(
    question: 'What is the minimum age to vote?',
    answer:
        'You must be at least 18 years old on the qualifying date announced for the electoral roll revision.',
    category: FaqCategory.eligibility,
  ),
  FaqItem(
    question: 'Who is eligible to enroll on the electoral roll?',
    answer:
        'Any citizen aged 18 or above who ordinarily resides in the constituency and is not legally disqualified may register to vote.',
    category: FaqCategory.eligibility,
  ),
  // Voter ID
  FaqItem(
    question: 'What is an e-EPIC?',
    answer:
        'e-EPIC is the official, non-editable digital PDF version of your Voter ID card. It can be downloaded from voters.eci.gov.in once your registration is approved.',
    category: FaqCategory.voterId,
  ),
  FaqItem(
    question: 'How do I correct my name, DOB, or address on my Voter ID?',
    answer:
        'Submit Form 8 on the Voter Services Portal with your EPIC number and upload supporting proof for the fields you want updated.',
    category: FaqCategory.voterId,
  ),
  FaqItem(
    question: 'What should I do if I lost my physical Voter ID card?',
    answer:
        'Request a replacement card using Form 8 online or download your digital e-EPIC copy for immediate use.',
    category: FaqCategory.voterId,
  ),
  // Documents
  FaqItem(
    question: 'Which documents are accepted as address proof?',
    answer:
        'Commonly accepted proofs include utility bills (water/electricity/gas), bank or post office passbook, Aadhaar card, Passport address page, or a registered rent/lease deed.',
    category: FaqCategory.documents,
  ),
  FaqItem(
    question: 'Which documents work as age proof?',
    answer:
        'Birth certificate, 10th or 12th board mark sheet, Passport, PAN card, or Driving License showing your date of birth.',
    category: FaqCategory.documents,
  ),
  // Polling Day
  FaqItem(
    question: 'Can I vote without a physical EPIC card?',
    answer:
        'Yes. As long as your name appears on the electoral roll, you can carry an approved alternative photo ID (Passport, Driving License, PAN, or Aadhaar) to verify identity at the booth.',
    category: FaqCategory.pollingDay,
  ),
  FaqItem(
    question: 'What is the toll-free official Voter Helpline number?',
    answer:
        'Dial 1950 for official assistance with registration, electoral roll lookup, corrections, and polling station details.',
    category: FaqCategory.pollingDay,
  ),
];

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  final _searchController = TextEditingController();
  FaqCategory? _selectedCategory;
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    final filtered = kFaqItems.where((item) {
      if (_selectedCategory != null && item.category != _selectedCategory) {
        return false;
      }
      return item.matches(_query);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () =>
              context.canPop() ? context.pop() : context.go('/home'),
        ),
        title: const Text('FAQs & Help'),
      ),
      body: SingleChildScrollView(
        child: ResponsiveLayout(
          maxWidth: 820,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Hero header
              AppCard(
                gradient: true,
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Frequently Asked Questions',
                      style: textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Find quick, clear answers about registration, eligibility, Voter ID, documents, and polling day.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              // Search input
              TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'Search FAQs (e.g. Form 6, e-EPIC, 1950)...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear_rounded),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _query = '');
                          },
                        )
                      : null,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              // Category filter chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ChoiceChip(
                      label: const Text('All'),
                      selected: _selectedCategory == null,
                      onSelected: (_) =>
                          setState(() => _selectedCategory = null),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    for (final category in FaqCategory.values) ...[
                      ChoiceChip(
                        avatar: Icon(category.icon, size: 16),
                        label: Text(category.label),
                        selected: _selectedCategory == category,
                        onSelected: (_) =>
                            setState(() => _selectedCategory = category),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              SectionHeader(
                title:
                    '${filtered.length} Question${filtered.length == 1 ? '' : 's'}',
              ),
              if (filtered.isEmpty)
                AppCard(
                  padding: EdgeInsets.zero,
                  child: AppEmptyState(
                    icon: Icons.help_outline_rounded,
                    title: 'No matching FAQs',
                    subtitle:
                        'Try a different keyword or clear the category filter.',
                    actionLabel: 'Reset Filters',
                    onAction: () {
                      _searchController.clear();
                      setState(() {
                        _query = '';
                        _selectedCategory = null;
                      });
                    },
                  ),
                )
              else
                for (final faq in filtered) ...[
                  AppCard(
                    padding: EdgeInsets.zero,
                    child: Theme(
                      data: Theme.of(context).copyWith(
                        dividerColor: Colors.transparent,
                      ),
                      child: ExpansionTile(
                        leading: CircleAvatar(
                          backgroundColor:
                              colorScheme.primary.withValues(alpha: 0.12),
                          child: Icon(
                            faq.category.icon,
                            color: colorScheme.primary,
                            size: 20,
                          ),
                        ),
                        title: Text(faq.question, style: textTheme.titleMedium),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primaryBlue
                                    .withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                faq.category.label,
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                        childrenPadding: const EdgeInsets.fromLTRB(
                          AppSpacing.md,
                          0,
                          AppSpacing.md,
                          AppSpacing.md,
                        ),
                        children: [
                          Text(faq.answer, style: textTheme.bodyMedium),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                ],
            ],
          ),
        ),
      ),
    );
  }
}
