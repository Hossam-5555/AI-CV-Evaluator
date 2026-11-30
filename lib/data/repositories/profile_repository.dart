import '../../core/constants/app_constants.dart';
import '../models/user_profile.dart';

class ProfileRepository {
  Future<UserProfile> fetchProfile() async {
    // TODO: GET /profile via ApiService (requires authentication)
    await Future<void>.delayed(AppConstants.mockLatency);
    return const UserProfile(
      name: 'Alex Rivera',
      title: 'Staff Distributed Systems Engineer',
      tierBadge: 'Staff / L6+',
      benchmarksLogged: 11,
    );
  }

  static const List<String> interviewerVoices = [
    'Staff Evaluator (Analytical & Rigorous)',
    'Principal Interviewer (Systems Deep-Dive)',
    'Friendly Coach (Supportive & Clear)',
  ];
}
