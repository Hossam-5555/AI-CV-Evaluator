import 'package:get/get.dart';

import '../core/constants/app_constants.dart';
import '../core/routes/app_routes.dart';
import '../core/services/myservices.dart';
import '../data/models/user_profile.dart';
import '../data/models/view_state.dart';
import '../data/repositories/profile_repository.dart';

class ProfileController extends GetxController {
  ProfileController({
    ProfileRepository? repository,
    Myservisec? services,
  })  : _repository = repository ?? ProfileRepository(),
        _services = services ?? Get.find<Myservisec>();

  final ProfileRepository _repository;
  final Myservisec _services;

  final state = const ViewState<UserProfile>.loading().obs;

  final autoplayAudio = true.obs;
  final audioPacing = 1.0.obs;
  final staffTierGrading = true.obs;
  final anonymizeCv = false.obs;
  final interviewerVoice = ProfileRepository.interviewerVoices.first.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSettings();
    load();
  }

  void _loadSettings() {
    final prefs = _services.sharedPreferences;
    autoplayAudio.value = prefs.getBool(AppConstants.keyAutoplayAudio) ?? true;
    audioPacing.value = prefs.getDouble(AppConstants.keyAudioPacing) ?? 1.0;
    staffTierGrading.value =
        prefs.getBool(AppConstants.keyStaffTierGrading) ?? true;
    anonymizeCv.value = prefs.getBool(AppConstants.keyAnonymizeCv) ?? false;
    interviewerVoice.value =
        prefs.getString(AppConstants.keyInterviewerVoice) ??
        ProfileRepository.interviewerVoices.first;
  }

  Future<void> load() async {
    state.value = const ViewState.loading();
    try {
      final profile = await _repository.fetchProfile();
      state.value = ViewState.success(profile);
    } catch (e) {
      state.value = ViewState.error(
        'Failed to load profile: @error'.trParams({'error': '$e'}),
      );
    }
  }

  void setAutoplay(bool value) {
    autoplayAudio.value = value;
    _services.sharedPreferences.setBool(AppConstants.keyAutoplayAudio, value);
  }

  void setAudioPacing(double value) {
    audioPacing.value = value;
    _services.sharedPreferences.setDouble(AppConstants.keyAudioPacing, value);
  }

  void setStaffTierGrading(bool value) {
    staffTierGrading.value = value;
    _services.sharedPreferences.setBool(
      AppConstants.keyStaffTierGrading,
      value,
    );
  }

  void setAnonymizeCv(bool value) {
    anonymizeCv.value = value;
    _services.sharedPreferences.setBool(AppConstants.keyAnonymizeCv, value);
  }

  void setInterviewerVoice(String value) {
    interviewerVoice.value = value;
    _services.sharedPreferences.setString(
      AppConstants.keyInterviewerVoice,
      value,
    );
  }

  void logout() {
    // TODO: Clear real auth session / tokens once authentication is implemented.
    _services.sharedPreferences.setBool(AppConstants.keyIsLoggedIn, false);
    Get.offAllNamed(AppRoutes.login);
  }
}
