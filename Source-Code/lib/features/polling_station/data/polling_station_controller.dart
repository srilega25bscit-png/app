import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_providers.dart';

const String _kLocationPermKey = 'polling_location_permission';
const String _kSavedBoothIdKey = 'polling_saved_booth_id';

enum LocationPermissionStatus {
  notRequested('Not Enabled'),
  granted('Enabled'),
  denied('Denied');

  const LocationPermissionStatus(this.label);
  final String label;
}

class PollingBooth {
  const PollingBooth({
    required this.id,
    required this.boothCode,
    required this.name,
    required this.constituency,
    required this.ward,
    required this.address,
    required this.timings,
    required this.accessibility,
    required this.distanceKm,
  });

  final String id;
  final String boothCode;
  final String name;
  final String constituency;
  final String ward;
  final String address;
  final String timings;
  final List<String> accessibility;
  final double distanceKm;
}

const List<PollingBooth> kVerifiedBoothDirectory = [
  PollingBooth(
    id: 'booth_101',
    boothCode: 'PS-101-A',
    name: 'Government Higher Secondary School (North Block)',
    constituency: 'Central Constituency',
    ward: 'Ward 12',
    address: '14 Gandhi Road, Near Town Hall',
    timings: '7:00 AM – 6:00 PM',
    accessibility: ['Wheelchair Ramp', 'Senior Priority Lane', 'Drinking Water'],
    distanceKm: 0.8,
  ),
  PollingBooth(
    id: 'booth_104',
    boothCode: 'PS-104-B',
    name: 'Municipal Primary School (East Wing)',
    constituency: 'Central Constituency',
    ward: 'Ward 14',
    address: '28 Anna Salai, Opposite Public Library',
    timings: '7:00 AM – 6:00 PM',
    accessibility: ['Wheelchair Ramp', 'Help Desk', 'Shade Seating'],
    distanceKm: 1.4,
  ),
  PollingBooth(
    id: 'booth_202',
    boothCode: 'PS-202-A',
    name: 'Community Civic Hall',
    constituency: 'North Constituency',
    ward: 'Ward 7',
    address: '5 Lake View Street, Sector 3',
    timings: '7:00 AM – 6:00 PM',
    accessibility: ['Assistance Desk', 'Drinking Water', 'Restrooms'],
    distanceKm: 2.1,
  ),
  PollingBooth(
    id: 'booth_309',
    boothCode: 'PS-309-C',
    name: 'St. Mary’s Model High School',
    constituency: 'South Constituency',
    ward: 'Ward 19',
    address: '92 College Avenue, South Extension',
    timings: '7:00 AM – 6:00 PM',
    accessibility: ['Wheelchair Ramp', 'Braille Ballot Guide', 'First Aid'],
    distanceKm: 3.0,
  ),
];

class PollingStationState {
  const PollingStationState({
    this.permissionStatus = LocationPermissionStatus.notRequested,
    this.savedBoothId,
    this.searchQuery = '',
  });

  final LocationPermissionStatus permissionStatus;
  final String? savedBoothId;
  final String searchQuery;

  PollingBooth? get savedBooth {
    if (savedBoothId == null) return null;
    for (final booth in kVerifiedBoothDirectory) {
      if (booth.id == savedBoothId) return booth;
    }
    return null;
  }

  List<PollingBooth> get filteredBooths {
    final q = searchQuery.trim().toLowerCase();
    final matches = q.isEmpty
        ? kVerifiedBoothDirectory
        : kVerifiedBoothDirectory.where((b) {
            return b.name.toLowerCase().contains(q) ||
                b.boothCode.toLowerCase().contains(q) ||
                b.constituency.toLowerCase().contains(q) ||
                b.ward.toLowerCase().contains(q) ||
                b.address.toLowerCase().contains(q);
          }).toList();

    if (permissionStatus == LocationPermissionStatus.granted) {
      final sorted = List<PollingBooth>.from(matches)
        ..sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
      return sorted;
    }
    return matches;
  }

  PollingStationState copyWith({
    LocationPermissionStatus? permissionStatus,
    String? savedBoothId,
    bool clearSavedBooth = false,
    String? searchQuery,
  }) {
    return PollingStationState(
      permissionStatus: permissionStatus ?? this.permissionStatus,
      savedBoothId:
          clearSavedBooth ? null : (savedBoothId ?? this.savedBoothId),
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

final pollingStationProvider =
    NotifierProvider<PollingStationController, PollingStationState>(
  PollingStationController.new,
);

class PollingStationController extends Notifier<PollingStationState> {
  @override
  PollingStationState build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final rawPerm = prefs.getString(_kLocationPermKey);
    final status = switch (rawPerm) {
      'granted' => LocationPermissionStatus.granted,
      'denied' => LocationPermissionStatus.denied,
      _ => LocationPermissionStatus.notRequested,
    };
    return PollingStationState(
      permissionStatus: status,
      savedBoothId: prefs.getString(_kSavedBoothIdKey),
    );
  }

  Future<void> setLocationPermission(LocationPermissionStatus status) async {
    state = state.copyWith(permissionStatus: status);
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setString(_kLocationPermKey, status.name);
  }

  Future<void> toggleSavedBooth(String boothId) async {
    final prefs = ref.read(sharedPreferencesProvider);
    if (state.savedBoothId == boothId) {
      state = state.copyWith(clearSavedBooth: true);
      await prefs.remove(_kSavedBoothIdKey);
    } else {
      state = state.copyWith(savedBoothId: boothId);
      await prefs.setString(_kSavedBoothIdKey, boothId);
    }
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }
}
