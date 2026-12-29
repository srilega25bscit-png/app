import 'package:material_ui/material_ui.dart';

enum SearchCategory {
  registration('Registration', Icons.app_registration_rounded),
  eligibility('Eligibility', Icons.verified_user_rounded),
  voterId('Voter ID', Icons.badge_rounded),
  documents('Documents', Icons.folder_copy_rounded),
  faqs('FAQs', Icons.help_outline_rounded),
  electionInfo('Election Info', Icons.account_balance_rounded);

  const SearchCategory(this.label, this.icon);
  final String label;
  final IconData icon;
}

class SearchEntry {
  const SearchEntry({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.route,
    this.keywords = const [],
    this.faqAnswer,
  });

  final String id;
  final String title;
  final String subtitle;
  final SearchCategory category;
  final String route;
  final List<String> keywords;
  final String? faqAnswer;

  bool matches(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return title.toLowerCase().contains(q) ||
        subtitle.toLowerCase().contains(q) ||
        category.label.toLowerCase().contains(q) ||
        (faqAnswer?.toLowerCase().contains(q) ?? false) ||
        keywords.any((k) => k.toLowerCase().contains(q));
  }
}

const List<SearchEntry> kGlobalSearchEntries = [
  // Registration
  SearchEntry(
    id: 'reg_form6',
    title: 'New Voter Registration (Form 6)',
    subtitle: 'Step-by-step instructions to enroll as a first-time voter.',
    category: SearchCategory.registration,
    route: '/registration-guide',
    keywords: ['enroll', 'apply', 'form 6', 'new voter', 'register'],
  ),
  SearchEntry(
    id: 'reg_blo',
    title: 'Track & Verify Registration Status',
    subtitle: 'Follow Booth Level Officer (BLO) verification with your reference ID.',
    category: SearchCategory.registration,
    route: '/registration-guide',
    keywords: ['track', 'status', 'blo', 'acknowledgment'],
  ),
  // Eligibility
  SearchEntry(
    id: 'elig_age',
    title: 'Minimum Voting Age (18+)',
    subtitle: 'Check age, citizenship, and constituency residency requirements.',
    category: SearchCategory.eligibility,
    route: '/eligibility',
    keywords: ['18', 'age', 'citizen', 'residency', 'qualify'],
  ),
  SearchEntry(
    id: 'elig_check',
    title: 'Interactive Eligibility Checklist',
    subtitle: 'Confirm all 6 core voting requirements offline.',
    category: SearchCategory.eligibility,
    route: '/eligibility',
    keywords: ['checklist', 'eligible', 'requirements'],
  ),
  // Voter ID
  SearchEntry(
    id: 'vid_epic',
    title: 'Voter ID (EPIC) Hub & Reference Card',
    subtitle: 'Save your EPIC number and view official download links.',
    category: SearchCategory.voterId,
    route: '/voter-id',
    keywords: ['epic', 'e-epic', 'card', 'voter id', 'download'],
  ),
  SearchEntry(
    id: 'vid_corr',
    title: 'Correction of Voter ID Details (Form 8)',
    subtitle: 'Update name, date of birth, photo, or address.',
    category: SearchCategory.voterId,
    route: '/voter-id',
    keywords: ['correction', 'update', 'form 8', 'name', 'address', 'change'],
  ),
  // Documents
  SearchEntry(
    id: 'doc_identity',
    title: 'Identity Proof Documents',
    subtitle: 'Aadhaar, Passport, PAN Card, Driving License, or Govt ID.',
    category: SearchCategory.documents,
    route: '/documents',
    keywords: ['aadhaar', 'passport', 'pan', 'driving license', 'identity'],
  ),
  SearchEntry(
    id: 'doc_age',
    title: 'Age Proof Documents',
    subtitle: 'Birth certificate, 10th/12th mark sheet, Passport, or PAN.',
    category: SearchCategory.documents,
    route: '/documents',
    keywords: ['birth certificate', 'dob', 'school', 'age proof'],
  ),
  SearchEntry(
    id: 'doc_address',
    title: 'Address Proof Documents',
    subtitle: 'Utility bill, bank passbook, Aadhaar, or registered lease deed.',
    category: SearchCategory.documents,
    route: '/documents',
    keywords: ['utility bill', 'passbook', 'lease', 'rent', 'address proof'],
  ),
  // FAQs
  SearchEntry(
    id: 'faq_no_epic',
    title: 'Can I vote without a physical EPIC card?',
    subtitle: 'FAQ · Alternative accepted photo ID proofs on polling day.',
    category: SearchCategory.faqs,
    route: '/voting-process',
    keywords: ['without card', 'photo id', 'alternative', 'faq'],
    faqAnswer:
        'Yes. If your name is on the electoral roll, you may carry an officially approved alternative photo ID (such as Passport, Driving License, PAN, or Aadhaar) to verify your identity at the polling station.',
  ),
  SearchEntry(
    id: 'faq_move',
    title: 'What if I moved to a new city or constituency?',
    subtitle: 'FAQ · Transferring your voter registration.',
    category: SearchCategory.faqs,
    route: '/voter-id',
    keywords: ['shifted', 'moved', 'transfer', 'address change', 'faq'],
    faqAnswer:
        'You should apply for shifting of residence using Form 8 on the Voter Services Portal (voters.eci.gov.in) with proof of your new address. Do not maintain duplicate registrations in two constituencies.',
  ),
  SearchEntry(
    id: 'faq_helpline',
    title: 'How do I contact official voter support?',
    subtitle: 'FAQ · Toll-free Voter Helpline 1950 and portals.',
    category: SearchCategory.faqs,
    route: '/registration-guide',
    keywords: ['help', 'helpline', '1950', 'support', 'contact', 'faq'],
    faqAnswer:
        'Call the toll-free Voter Helpline at 1950 or visit voters.eci.gov.in for official assistance with registration, corrections, and polling station lookup.',
  ),
  // Election Info
  SearchEntry(
    id: 'info_types',
    title: 'Types of Elections',
    subtitle: 'General, State Assembly, Local Body, and By-Elections.',
    category: SearchCategory.electionInfo,
    route: '/election-info',
    keywords: ['general', 'state', 'local', 'by-election', 'types'],
  ),
  SearchEntry(
    id: 'info_systems',
    title: 'Democratic Systems & Secret Ballot',
    subtitle: 'First-Past-The-Post, Parliamentary Democracy, and ballot privacy.',
    category: SearchCategory.electionInfo,
    route: '/election-info',
    keywords: ['fptp', 'parliamentary', 'democracy', 'secret ballot'],
  ),
  SearchEntry(
    id: 'info_polling',
    title: 'Polling Day Process & Guidelines',
    subtitle: '6-step voting flow, VVPAT check, and Do’s & Don’ts.',
    category: SearchCategory.electionInfo,
    route: '/voting-process',
    keywords: ['polling', 'vvpat', 'evm', 'booth', 'guidelines', 'vote'],
  ),
];
