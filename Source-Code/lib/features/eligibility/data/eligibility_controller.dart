import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/database_providers.dart';

const String _kCheckedKey = 'eligibility_checked_ids';

class EligibilityRequirement {
  const EligibilityRequirement({
    required this.id,
    required this.category,
    required this.title,
    required this.description,
    required this.icon,
  });

  final String id;
  final String category;
  final String title;
  final String description;
  final IconData icon;
}

const List<EligibilityRequirement> kEligibilityRequirements = [
  EligibilityRequirement(
    id: 'age',
    category: 'Age',
    title: 'I am 18 years old or older',
    description:
        'You must reach the minimum legal voting age on or before the qualifying election date.',
    icon: Icons.cake_rounded,
  ),
  EligibilityRequirement(
    id: 'citizenship',
    category: 'Citizenship',
    title: 'I am a legal citizen',
    description:
        'Only recognized citizens are eligible to enroll on the electoral roll and cast a vote.',
    icon: Icons.flag_rounded,
  ),
  EligibilityRequirement(
    id: 'residency',
    category: 'Residency',
    title: 'I reside in my constituency',
    description:
        'You must normally live in the ward or constituency where you are submitting your registration.',
    icon: Icons.home_work_rounded,
  ),
  EligibilityRequirement(
    id: 'single_roll',
    category: 'Roll Status',
    title: 'Not enrolled elsewhere',
    description:
        'Your name should appear in only one constituency list. Apply for transfer if you moved.',
    icon: Icons.how_to_reg_rounded,
  ),
  EligibilityRequirement(
    id: 'documents',
    category: 'Documents',
    title: 'I have valid ID & address proof',
    description:
        'Keep a government-issued photo ID and current address verification document handy.',
    icon: Icons.badge_rounded,
  ),
  EligibilityRequirement(
    id: 'legal',
    category: 'Legal',
    title: 'No voting disqualifications',
    description:
        'Confirm you are not legally disqualified from voting under current election regulations.',
    icon: Icons.gavel_rounded,
  ),
];

class EligibilityState {
  const EligibilityState({this.checkedIds = const {}});

  final Set<String> checkedIds;

  int get checkedCount => checkedIds.length;
  int get totalCount => kEligibilityRequirements.length;
  double get progress => totalCount == 0 ? 0 : checkedCount / totalCount;
  bool get isLikelyEligible => checkedCount == totalCount;
}

final eligibilityControllerProvider =
    NotifierProvider<EligibilityController, EligibilityState>(
  EligibilityController.new,
);

class EligibilityController extends Notifier<EligibilityState> {
  @override
  EligibilityState build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final saved = prefs.getStringList(_kCheckedKey) ?? const [];
    return EligibilityState(checkedIds: saved.toSet());
  }

  Future<void> toggle(String id) async {
    final next = Set<String>.from(state.checkedIds);
    if (!next.add(id)) {
      next.remove(id);
    }
    state = EligibilityState(checkedIds: next);
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setStringList(_kCheckedKey, next.toList());
  }

  Future<void> reset() async {
    state = const EligibilityState();
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.remove(_kCheckedKey);
  }
}
