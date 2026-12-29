import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/responsive_layout.dart';
import '../../../core/widgets/section_header.dart';
import '../data/polling_station_controller.dart';

class _OfficialSearchLink {
  const _OfficialSearchLink({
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

const List<_OfficialSearchLink> _officialSearchLinks = [
  _OfficialSearchLink(
    title: 'Electoral Roll & Booth Search',
    value: 'https://electoralsearch.eci.gov.in',
    subtitle: 'Find your official polling station by EPIC number or details.',
    icon: Icons.search_rounded,
  ),
  _OfficialSearchLink(
    title: 'Voter Services Portal',
    value: 'https://voters.eci.gov.in',
    subtitle: 'Verify constituency, polling booth code, and roll status.',
    icon: Icons.public_rounded,
  ),
  _OfficialSearchLink(
    title: 'Voter Helpline',
    value: '1950',
    subtitle: 'Toll-free official assistance for locating your booth.',
    icon: Icons.call_rounded,
  ),
];

class PollingStationScreen extends ConsumerStatefulWidget {
  const PollingStationScreen({super.key});

  @override
  ConsumerState<PollingStationScreen> createState() =>
      _PollingStationScreenState();
}

class _PollingStationScreenState extends ConsumerState<PollingStationScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _copy(String label, String value) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$label copied: $value')),
    );
  }

  Future<void> _promptLocationPermission() async {
    final result = await showDialog<LocationPermissionStatus>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Location Permission'),
        content: const Text(
          'Allow Electra to use your location preference to sort nearby polling stations by distance. Always verify your assigned booth on the official portal.',
        ),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.of(context).pop(LocationPermissionStatus.denied),
            child: const Text('Deny'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.of(context).pop(LocationPermissionStatus.granted),
            child: const Text('Allow'),
          ),
        ],
      ),
    );
    if (result == null) return;
    await ref
        .read(pollingStationProvider.notifier)
        .setLocationPermission(result);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(pollingStationProvider);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final booths = state.filteredBooths;
    final savedBooth = state.savedBooth;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () =>
              context.canPop() ? context.pop() : context.go('/home'),
        ),
        title: const Text('Polling Station'),
      ),
      body: SingleChildScrollView(
        child: ResponsiveLayout(
          maxWidth: 820,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Hero summary card
              AppCard(
                gradient: true,
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: state.permissionStatus ==
                                LocationPermissionStatus.granted
                            ? AppColors.success
                            : Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            state.permissionStatus ==
                                    LocationPermissionStatus.granted
                                ? Icons.my_location_rounded
                                : Icons.location_searching_rounded,
                            size: 14,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Location: ${state.permissionStatus.label}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      savedBooth != null
                          ? savedBooth.name
                          : 'Find Your Polling Booth',
                      style: textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      savedBooth != null
                          ? '${savedBooth.boothCode} · ${savedBooth.address}'
                          : 'Enable location preference or search by constituency, ward, or booth code.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              // Location permission card
              AppCard(
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor:
                          colorScheme.primary.withValues(alpha: 0.12),
                      child: Icon(
                        Icons.location_on_rounded,
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Location Access', style: textTheme.titleMedium),
                          Text(
                            state.permissionStatus ==
                                    LocationPermissionStatus.granted
                                ? 'Booths are sorted by approximate distance.'
                                : 'Grant permission to sort nearby booths first.',
                            style: textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    AppButton(
                      label: state.permissionStatus ==
                              LocationPermissionStatus.granted
                          ? 'Update'
                          : 'Allow',
                      outlined: state.permissionStatus ==
                          LocationPermissionStatus.granted,
                      onPressed: _promptLocationPermission,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Search input
              const SectionHeader(title: 'Search Polling Booths'),
              TextField(
                controller: _searchController,
                onChanged: (value) => ref
                    .read(pollingStationProvider.notifier)
                    .setSearchQuery(value),
                decoration: InputDecoration(
                  hintText: 'Search by booth name, code, ward, or constituency',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: state.searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear_rounded),
                          onPressed: () {
                            _searchController.clear();
                            ref
                                .read(pollingStationProvider.notifier)
                                .setSearchQuery('');
                          },
                        )
                      : null,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Showing offline reference booth directory. Confirm your final booth assignment via the official search links below.',
                style: textTheme.bodySmall,
              ),
              const SizedBox(height: AppSpacing.md),
              if (booths.isEmpty)
                const AppCard(
                  child: ListTile(
                    leading: Icon(Icons.search_off_rounded),
                    title: Text('No matching polling booths found'),
                    subtitle:
                        Text('Try searching with a different ward or code.'),
                  ),
                )
              else
                for (final booth in booths) ...[
                  _BoothCard(
                    booth: booth,
                    isSaved: state.savedBoothId == booth.id,
                    showDistance: state.permissionStatus ==
                        LocationPermissionStatus.granted,
                    onToggleSave: () => ref
                        .read(pollingStationProvider.notifier)
                        .toggleSavedBooth(booth.id),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                ],
              const SizedBox(height: AppSpacing.lg),
              // Official polling station search services
              const SectionHeader(title: 'Official Search Services'),
              for (final link in _officialSearchLinks) ...[
                AppCard(
                  onTap: () => _copy(link.title, link.value),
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
                        onPressed: () => _copy(link.title, link.value),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              const SizedBox(height: AppSpacing.md),
              AppButton(
                label: 'Open Voting Process Guide',
                icon: Icons.how_to_vote_rounded,
                onPressed: () => context.push('/voting-process'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BoothCard extends StatelessWidget {
  const _BoothCard({
    required this.booth,
    required this.isSaved,
    required this.showDistance,
    required this.onToggleSave,
  });

  final PollingBooth booth;
  final bool isSaved;
  final bool showDistance;
  final VoidCallback onToggleSave;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  booth.boothCode,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text('${booth.ward} · ${booth.constituency}',
                  style: textTheme.bodySmall),
              const Spacer(),
              if (showDistance)
                Text(
                  '${booth.distanceKm.toStringAsFixed(1)} km',
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.success,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(booth.name, style: textTheme.titleMedium),
          const SizedBox(height: 2),
          Text(booth.address, style: textTheme.bodyMedium),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.schedule_rounded,
                  size: 14, color: colorScheme.onSurfaceVariant),
              const SizedBox(width: 4),
              Text(booth.timings, style: textTheme.bodySmall),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final feature in booth.accessibility)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(feature, style: textTheme.bodySmall),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: onToggleSave,
              icon: Icon(
                isSaved ? Icons.bookmark_rounded : Icons.bookmark_add_outlined,
                size: 18,
              ),
              label: Text(isSaved ? 'Saved as My Booth' : 'Set as My Booth'),
            ),
          ),
        ],
      ),
    );
  }
}
