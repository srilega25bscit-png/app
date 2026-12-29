import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/database_providers.dart';

const String _kCompletedStepsKey = 'registration_guide_completed_steps';

class RegistrationStep {
  const RegistrationStep({
    required this.id,
    required this.stepNumber,
    required this.title,
    required this.summary,
    required this.tip,
    required this.icon,
  });

  final String id;
  final int stepNumber;
  final String title;
  final String summary;
  final String tip;
  final IconData icon;
}

const List<RegistrationStep> kRegistrationSteps = [
  RegistrationStep(
    id: 'step_eligibility',
    stepNumber: 1,
    title: 'Confirm Eligibility',
    summary:
        'Verify you meet age (18+), citizenship, and residency requirements before applying.',
    tip: 'Use the Electra Eligibility Checker to confirm all 6 criteria.',
    icon: Icons.verified_user_rounded,
  ),
  RegistrationStep(
    id: 'step_documents',
    stepNumber: 2,
    title: 'Gather Required Details',
    summary:
        'Keep your full name, date of birth, address, identity proof, address proof, and a passport-size photo ready.',
    tip: 'Ensure digital copies are clear, readable, and under the portal size limit.',
    icon: Icons.folder_copy_rounded,
  ),
  RegistrationStep(
    id: 'step_apply',
    stepNumber: 3,
    title: 'Submit Application (Form 6)',
    summary:
        'Fill out the new voter enrollment form online on the official Voter Services Portal or in person at your local electoral office.',
    tip: 'Double-check spelling of your name and address exactly as shown on your ID.',
    icon: Icons.edit_document,
  ),
  RegistrationStep(
    id: 'step_verify',
    stepNumber: 4,
    title: 'Track & Verify Status',
    summary:
        'Save your acknowledgment reference number and track verification by your assigned Booth Level Officer (BLO).',
    tip: 'Keep your phone reachable in case the officer requests confirmation.',
    icon: Icons.track_changes_rounded,
  ),
  RegistrationStep(
    id: 'step_epic',
    stepNumber: 5,
    title: 'Receive Voter ID (e-EPIC)',
    summary:
        'Once approved, your name is added to the electoral roll and you can download your digital e-EPIC card.',
    tip: 'Verify your polling station details before election day.',
    icon: Icons.badge_rounded,
  ),
];

class RegistrationGuideState {
  const RegistrationGuideState({this.completedIds = const {}});

  final Set<String> completedIds;

  int get completedCount => completedIds.length;
  int get totalCount => kRegistrationSteps.length;
  double get progress => totalCount == 0 ? 0 : completedCount / totalCount;
  bool get isComplete => completedCount == totalCount;
}

final registrationGuideProvider =
    NotifierProvider<RegistrationGuideController, RegistrationGuideState>(
  RegistrationGuideController.new,
);

class RegistrationGuideController extends Notifier<RegistrationGuideState> {
  @override
  RegistrationGuideState build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final saved = prefs.getStringList(_kCompletedStepsKey) ?? const [];
    return RegistrationGuideState(completedIds: saved.toSet());
  }

  Future<void> toggleStep(String id) async {
    final next = Set<String>.from(state.completedIds);
    if (!next.add(id)) {
      next.remove(id);
    }
    state = RegistrationGuideState(completedIds: next);
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setStringList(_kCompletedStepsKey, next.toList());
  }

  Future<void> reset() async {
    state = const RegistrationGuideState();
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.remove(_kCompletedStepsKey);
  }
}
