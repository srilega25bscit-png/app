import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/responsive_layout.dart';
import '../../../core/widgets/section_header.dart';
import '../../auth/data/auth_controller.dart';
import '../../onboarding/data/onboarding_controller.dart';
import '../data/profile_controller.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _dobController;
  late final TextEditingController _constituencyController;
  late final TextEditingController _addressController;

  @override
  void initState() {
    super.initState();
    final profile = ref.read(profileControllerProvider);
    _nameController = TextEditingController(text: profile.fullName);
    _phoneController = TextEditingController(text: profile.phone);
    _dobController = TextEditingController(text: profile.dateOfBirth);
    _constituencyController = TextEditingController(text: profile.constituency);
    _addressController = TextEditingController(text: profile.address);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _dobController.dispose();
    _constituencyController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;
    await ref.read(profileControllerProvider.notifier).savePersonalInfo(
          fullName: _nameController.text,
          phone: _phoneController.text,
          dateOfBirth: _dobController.text,
          constituency: _constituencyController.text,
          address: _addressController.text,
        );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile updated successfully')),
    );
  }

  void _showAvatarPicker() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => Consumer(
        builder: (context, ref, _) {
          final profile = ref.watch(profileControllerProvider);
          final textTheme = Theme.of(context).textTheme;

          return Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              0,
              AppSpacing.lg,
              AppSpacing.xl,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Choose Profile Picture Style',
                    style: textTheme.titleLarge),
                const SizedBox(height: AppSpacing.md),
                Text('Color', style: textTheme.titleSmall),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  children: List.generate(kAvatarColors.length, (i) {
                    final selected = profile.avatarColorIndex == i;
                    return InkWell(
                      onTap: () => ref
                          .read(profileControllerProvider.notifier)
                          .setAvatar(colorIndex: i),
                      customBorder: const CircleBorder(),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: kAvatarColors[i],
                          shape: BoxShape.circle,
                          border: selected
                              ? Border.all(color: Colors.white, width: 3)
                              : null,
                          boxShadow: selected
                              ? [
                                  BoxShadow(
                                    color:
                                        kAvatarColors[i].withValues(alpha: 0.5),
                                    blurRadius: 8,
                                  ),
                                ]
                              : null,
                        ),
                        child: selected
                            ? const Icon(Icons.check_rounded,
                                color: Colors.white)
                            : null,
                      ),
                    );
                  }),
                ),
                const SizedBox(height: AppSpacing.md),
                Text('Icon', style: textTheme.titleSmall),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  children: List.generate(kAvatarIcons.length, (i) {
                    final selected = profile.avatarIconIndex == i;
                    return InkWell(
                      onTap: () => ref
                          .read(profileControllerProvider.notifier)
                          .setAvatar(iconIndex: i),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: selected
                              ? profile.avatarColor.withValues(alpha: 0.16)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: selected
                                ? profile.avatarColor
                                : Theme.of(context).colorScheme.outline,
                          ),
                        ),
                        child: Icon(
                          kAvatarIcons[i],
                          color: profile.avatarColor,
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _confirmLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Log Out'),
        content: const Text('Are you sure you want to sign out of Electra?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await ref.read(authControllerProvider.notifier).logout();
    if (!mounted) return;
    context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(profileControllerProvider);
    final authUser = ref.watch(authControllerProvider).user;
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final displayName =
        profile.fullName.isNotEmpty ? profile.fullName : 'Electra Voter';

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.canPop() ? context.pop() : context.go('/home'),
        ),
        title: const Text('Profile'),
      ),
      body: SingleChildScrollView(
        child: ResponsiveLayout(
          maxWidth: 720,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Profile avatar header card
              AppCard(
                gradient: true,
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 88,
                          height: 88,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.16),
                                blurRadius: 16,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Icon(
                            profile.avatarIcon,
                            size: 46,
                            color: profile.avatarColor,
                          ),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Material(
                            color: AppColors.primaryDark,
                            shape: const CircleBorder(),
                            child: InkWell(
                              onTap: _showAvatarPicker,
                              customBorder: const CircleBorder(),
                              child: const Padding(
                                padding: EdgeInsets.all(6),
                                child: Icon(
                                  Icons.edit_rounded,
                                  size: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      displayName,
                      style: textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      authUser?.email ?? 'Sign in to sync your account',
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Editable personal information
              const SectionHeader(title: 'Personal Information'),
              AppCard(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextFormField(
                        controller: _nameController,
                        textCapitalization: TextCapitalization.words,
                        decoration: const InputDecoration(
                          labelText: 'Full Name',
                          prefixIcon: Icon(Icons.person_outline_rounded),
                        ),
                        validator: (v) {
                          if ((v ?? '').trim().length < 2) {
                            return 'Enter your full name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: AppSpacing.md),
                      TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: 'Phone Number',
                          prefixIcon: Icon(Icons.phone_outlined),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      TextFormField(
                        controller: _dobController,
                        decoration: const InputDecoration(
                          labelText: 'Date of Birth (YYYY-MM-DD)',
                          prefixIcon: Icon(Icons.cake_outlined),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      TextFormField(
                        controller: _constituencyController,
                        decoration: const InputDecoration(
                          labelText: 'Constituency / Ward',
                          prefixIcon: Icon(Icons.location_city_outlined),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      TextFormField(
                        controller: _addressController,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          labelText: 'Residential Address',
                          prefixIcon: Icon(Icons.home_outlined),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AppButton(
                        label: 'Save Changes',
                        icon: Icons.save_rounded,
                        onPressed: _saveProfile,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Preferences
              const SectionHeader(title: 'Preferences'),
              AppCard(
                child: Column(
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('Polling Day Reminders',
                          style: textTheme.titleMedium),
                      subtitle: Text('Get reminders for upcoming voting dates.',
                          style: textTheme.bodySmall),
                      value: profile.pollingReminders,
                      onChanged: (v) => ref
                          .read(profileControllerProvider.notifier)
                          .updatePreferences(pollingReminders: v),
                    ),
                    const Divider(),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('Election Updates Alerts',
                          style: textTheme.titleMedium),
                      subtitle: Text('Receive voter roll & awareness notices.',
                          style: textTheme.bodySmall),
                      value: profile.electionUpdatesAlerts,
                      onChanged: (v) => ref
                          .read(profileControllerProvider.notifier)
                          .updatePreferences(electionUpdatesAlerts: v),
                    ),
                    const Divider(),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.language_rounded,
                          color: colorScheme.primary),
                      title: Text('Language', style: textTheme.titleMedium),
                      trailing: DropdownButton<String>(
                        value: profile.language,
                        underline: const SizedBox.shrink(),
                        items: const ['English', 'Tamil', 'Hindi']
                            .map((lang) => DropdownMenuItem(
                                  value: lang,
                                  child: Text(lang),
                                ))
                            .toList(),
                        onChanged: (lang) {
                          if (lang == null) return;
                          ref
                              .read(profileControllerProvider.notifier)
                              .updatePreferences(language: lang);
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Account settings
              const SectionHeader(title: 'Account Settings'),
              AppCard(
                child: Column(
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.bookmarks_outlined,
                          color: colorScheme.primary),
                      title: Text('Saved Bookmarks',
                          style: textTheme.titleMedium),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => context.push('/bookmarks'),
                    ),
                    const Divider(),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.badge_outlined,
                          color: colorScheme.primary),
                      title: Text('Voter ID (EPIC) Hub',
                          style: textTheme.titleMedium),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => context.push('/voter-id'),
                    ),
                    const Divider(),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.lock_reset_rounded,
                          color: colorScheme.primary),
                      title: Text('Reset Password',
                          style: textTheme.titleMedium),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => context.go('/forgot-password'),
                    ),
                    const Divider(),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.replay_rounded,
                          color: colorScheme.primary),
                      title: Text('Replay Onboarding Tour',
                          style: textTheme.titleMedium),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () async {
                        await ref
                            .read(onboardingCompletedProvider.notifier)
                            .resetOnboarding();
                        if (!context.mounted) return;
                        context.go('/onboarding');
                      },
                    ),
                    const Divider(),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.logout_rounded,
                          color: AppColors.error),
                      title: Text(
                        'Log Out',
                        style: textTheme.titleMedium
                            ?.copyWith(color: AppColors.error),
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: _confirmLogout,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
