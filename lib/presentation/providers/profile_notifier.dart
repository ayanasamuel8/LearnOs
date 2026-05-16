import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/course_providers.dart';
import '../../core/utils/result.dart';
import '../../domain/entities/certificate.dart';

class ProfileState {
  const ProfileState({
    required this.name,
    required this.bio,
    required this.coursesCount,
    required this.learnedHours,
    required this.dayStreak,
    required this.certificates,
  });

  final String name;
  final String bio;
  final int coursesCount;
  final int learnedHours;
  final int dayStreak;
  final List<Certificate> certificates;
}

class ProfileNotifier extends AsyncNotifier<ProfileState> {
  @override
  Future<ProfileState> build() async {
    final certsResult = await ref.read(getCertificatesUseCaseProvider)();
    final certs = certsResult.when(success: (d) => d, failure: (_) => <Certificate>[]);
    return ProfileState(
      name: 'Ayana Johnson',
      bio: 'Flutter developer & design enthusiast',
      coursesCount: 12,
      learnedHours: 48,
      dayStreak: 7,
      certificates: certs,
    );
  }
}

final profileNotifierProvider =
    AsyncNotifierProvider<ProfileNotifier, ProfileState>(ProfileNotifier.new);
