import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/database_providers.dart';

const String _kDocumentsCheckedKey = 'documents_checked_ids';

enum DocumentCategory {
  identity('Identity Proof', Icons.badge_rounded),
  age('Age Proof', Icons.cake_rounded),
  address('Address Proof', Icons.home_work_rounded);

  const DocumentCategory(this.label, this.icon);
  final String label;
  final IconData icon;
}

class DocumentItem {
  const DocumentItem({
    required this.id,
    required this.category,
    required this.title,
    required this.example,
  });

  final String id;
  final DocumentCategory category;
  final String title;
  final String example;
}

const List<DocumentItem> kRequiredDocuments = [
  // Identity Proof
  DocumentItem(
    id: 'id_aadhaar',
    category: DocumentCategory.identity,
    title: 'Aadhaar Card',
    example: 'Clear front/back scan showing photo and name',
  ),
  DocumentItem(
    id: 'id_passport',
    category: DocumentCategory.identity,
    title: 'Indian Passport',
    example: 'Valid photo & personal details page',
  ),
  DocumentItem(
    id: 'id_pan',
    category: DocumentCategory.identity,
    title: 'PAN Card',
    example: 'Government-issued card with photo and full name',
  ),
  DocumentItem(
    id: 'id_dl',
    category: DocumentCategory.identity,
    title: 'Driving License',
    example: 'Valid license issued by transport authority',
  ),
  DocumentItem(
    id: 'id_service',
    category: DocumentCategory.identity,
    title: 'Government Service ID',
    example: 'Central/State Govt or PSU employee photo ID',
  ),

  // Age Proof
  DocumentItem(
    id: 'age_birth',
    category: DocumentCategory.age,
    title: 'Birth Certificate',
    example: 'Issued by municipal body or Registrar of Births',
  ),
  DocumentItem(
    id: 'age_school',
    category: DocumentCategory.age,
    title: '10th / 12th Certificate',
    example: 'Board mark sheet showing date of birth',
  ),
  DocumentItem(
    id: 'age_passport',
    category: DocumentCategory.age,
    title: 'Passport (DOB Page)',
    example: 'Valid passport verifying age 18+',
  ),
  DocumentItem(
    id: 'age_pan',
    category: DocumentCategory.age,
    title: 'PAN Card',
    example: 'Displays legal name and date of birth',
  ),
  DocumentItem(
    id: 'age_dl',
    category: DocumentCategory.age,
    title: 'Driving License',
    example: 'Valid license confirming date of birth',
  ),

  // Address Proof
  DocumentItem(
    id: 'addr_utility',
    category: DocumentCategory.address,
    title: 'Utility Bill',
    example: 'Water, electricity, or gas bill (not older than 1 year)',
  ),
  DocumentItem(
    id: 'addr_bank',
    category: DocumentCategory.address,
    title: 'Bank / Post Office Passbook',
    example: 'Current address page with recent entries',
  ),
  DocumentItem(
    id: 'addr_aadhaar',
    category: DocumentCategory.address,
    title: 'Aadhaar Card',
    example: 'Back side displaying current residential address',
  ),
  DocumentItem(
    id: 'addr_passport',
    category: DocumentCategory.address,
    title: 'Passport (Address Page)',
    example: 'Last page showing current address',
  ),
  DocumentItem(
    id: 'addr_rent',
    category: DocumentCategory.address,
    title: 'Registered Rent / Lease Deed',
    example: 'Signed lease agreement for your current residence',
  ),
];

class DocumentsState {
  const DocumentsState({this.checkedIds = const {}});

  final Set<String> checkedIds;

  int get checkedCount => checkedIds.length;
  int get totalCount => kRequiredDocuments.length;
  double get progress => totalCount == 0 ? 0 : checkedCount / totalCount;

  int checkedInCategory(DocumentCategory category) {
    return kRequiredDocuments
        .where((d) => d.category == category && checkedIds.contains(d.id))
        .length;
  }

  String buildExportChecklist() {
    final buffer = StringBuffer()
      ..writeln('ELECTRA - REQUIRED VOTER DOCUMENTS CHECKLIST')
      ..writeln('============================================')
      ..writeln();

    for (final category in DocumentCategory.values) {
      buffer.writeln(category.label.toUpperCase());
      buffer.writeln('--------------------------------------------');
      final items = kRequiredDocuments.where((d) => d.category == category);
      for (final item in items) {
        final mark = checkedIds.contains(item.id) ? '[x]' : '[ ]';
        buffer.writeln('$mark ${item.title} - ${item.example}');
      }
      buffer.writeln();
    }

    buffer.writeln('Tip: You generally need at least 1 accepted document');
    buffer.writeln('for each category (Identity, Age, and Address).');
    return buffer.toString();
  }
}

final documentsControllerProvider =
    NotifierProvider<DocumentsController, DocumentsState>(
  DocumentsController.new,
);

class DocumentsController extends Notifier<DocumentsState> {
  @override
  DocumentsState build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final saved = prefs.getStringList(_kDocumentsCheckedKey) ?? const [];
    return DocumentsState(checkedIds: saved.toSet());
  }

  Future<void> toggle(String id) async {
    final next = Set<String>.from(state.checkedIds);
    if (!next.add(id)) {
      next.remove(id);
    }
    state = DocumentsState(checkedIds: next);
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setStringList(_kDocumentsCheckedKey, next.toList());
  }

  Future<void> reset() async {
    state = const DocumentsState();
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.remove(_kDocumentsCheckedKey);
  }
}
