import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/database_providers.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/responsive_layout.dart';
import '../../../core/widgets/section_header.dart';
import '../../profile/data/profile_controller.dart';

const String _kEpicNumberKey = 'voter_id_epic_number';

final epicNumberProvider = NotifierProvider<EpicNumberController, String>(
  EpicNumberController.new,
);

class EpicNumberController extends Notifier<String> {
  @override
  String build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    return prefs.getString(_kEpicNumberKey) ?? '';
  }

  Future<void> save(String value) async {
    final normalized = value.trim().toUpperCase();
    state = normalized;
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setString(_kEpicNumberKey, normalized);
  }
}

class _StatusLink {
  const _StatusLink({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
}

const List<_StatusLink> _statusLinks = [
  _StatusLink(
    title: 'Track Application Status',
    value: 'https://voters.eci.gov.in/home/track',
    subtitle: 'Check Form 6 or Form 8 progress using your reference number.',
    icon: Icons.track_changes_rounded,
  ),
  _StatusLink(
    title: 'Download e-EPIC',
    value: 'https://voters.eci.gov.in/download-eroll',
    subtitle: 'Access your official digital Voter ID PDF copy.',
    icon: Icons.download_rounded,
  ),
  _StatusLink(
    title: 'Electoral Roll Search',
    value: 'https://electoralsearch.eci.gov.in',
    subtitle: 'Confirm your name, EPIC number, and polling booth details.',
    icon: Icons.search_rounded,
  ),
  _StatusLink(
    title: 'Voter Helpline',
    value: '1950',
    subtitle: 'Toll-free support for Voter ID issuance and corrections.',
    icon: Icons.call_rounded,
  ),
];

class VoterIdScreen extends ConsumerWidget {
  const VoterIdScreen({super.key});

  Future<void> _copy(BuildContext context, String label, String value) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$label copied: $value')),
    );
  }

  Future<void> _editEpicNumber(
    BuildContext context,
    WidgetRef ref,
    String current,
  ) async {
    final controller = TextEditingController(text: current);
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Save EPIC Number'),
        content: TextField(
          controller: controller,
          textCapitalization: TextCapitalization.characters,
          decoration: const InputDecoration(
            labelText: 'EPIC / Voter ID Number',
            hintText: 'e.g. ABC1234567',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(controller.text),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (result == null) return;
    await ref.read(epicNumberProvider.notifier).save(result);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileControllerProvider);
    final epicNumber = ref.watch(epicNumberProvider);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final displayName =
        profile.fullName.isNotEmpty ? profile.fullName : 'Electra Voter';

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () =>
              context.canPop() ? context.pop() : context.go('/home'),
        ),
        title: const Text('Voter ID (EPIC)'),
      ),
      body: SingleChildScrollView(
        child: ResponsiveLayout(
          maxWidth: 820,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Digital EPIC reference card
              AppCard(
                gradient: true,
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'LOCAL REFERENCE CARD',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          tooltip: 'Edit EPIC Number',
                          icon: const Icon(Icons.edit_rounded,
                              color: Colors.white),
                          onPressed: () =>
                              _editEpicNumber(context, ref, epicNumber),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      epicNumber.isNotEmpty ? epicNumber : 'Not Added Yet',
                      style: textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      displayName,
                      style: textTheme.titleMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.95),
                      ),
                    ),
                    if (profile.constituency.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        'Constituency: ${profile.constituency}',
                        style: textTheme.bodySmall?.copyWith(
                          color: Colors.white.withValues(alpha: 0.85),
                        ),
                      ),
                    ],
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Note: Store your EPIC number here for quick offline reference. Official IDs are issued only by the Election Commission.',
                      style: textTheme.bodySmall?.copyWith(
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Application guidance
              const SectionHeader(title: 'Application Guidance'),
              AppCard(
                child: Column(
                  children: [
                    _InfoRow(
                      icon: Icons.person_add_alt_1_rounded,
                      title: 'New Voter ID (Form 6)',
                      subtitle:
                          'Submit Form 6 online with ID, address proof, and photo for first-time issuance.',
                      color: colorScheme.primary,
                    ),
                    const Divider(height: AppSpacing.lg),
                    _InfoRow(
                      icon: Icons.credit_card_rounded,
                      title: 'Replacement Card (Form 8)',
                      subtitle:
                          'Request a duplicate EPIC card if your original is lost, damaged, or unreadable.',
                      color: colorScheme.primary,
                    ),
                    const Divider(height: AppSpacing.lg),
                    _InfoRow(
                      icon: Icons.download_for_offline_rounded,
                      title: 'Digital e-EPIC',
                      subtitle:
                          'After approval, download your official digital e-EPIC PDF with your registered mobile number.',
                      color: colorScheme.primary,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Correction procedures
              const SectionHeader(title: 'Correction Procedures'),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Update Name, DOB, Photo, or Address (Form 8)',
                      style: textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      '1. Visit the Voter Services Portal and select "Correction of Entries in Existing Electoral Roll" (Form 8).\n'
                      '2. Enter your EPIC number and choose the specific field(s) to update.\n'
                      '3. Upload valid supporting documentary proof for each change.\n'
                      '4. Submit and save your acknowledgment number to track BLO verification.',
                      style: textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Official status-checking links
              const SectionHeader(title: 'Official Status & Download Links'),
              for (final link in _statusLinks) ...[
                AppCard(
                  onTap: () => _copy(context, link.title, link.value),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor:
                            colorScheme.primary.withValues(alpha: 0.12),
                        child: Icon(link.icon,
                            color: colorScheme.primary, size: 20),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(link.title, style: textTheme.titleMedium),
                            Text(link.subtitle, style: textTheme.bodySmall),
                            const SizedBox(height: 2),
                            Text(
                              link.value,
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Copy',
                        icon: const Icon(Icons.copy_rounded, size: 18),
                        onPressed: () => _copy(context, link.title, link.value),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              const SizedBox(height: AppSpacing.md),
              AppButton(
                label: 'Open Registration Guide',
                icon: Icons.app_registration_rounded,
                onPressed: () => context.push('/registration-guide'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.12),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: textTheme.titleMedium),
              const SizedBox(height: 2),
              Text(subtitle, style: textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}
