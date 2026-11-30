abstract final class AppConstants {
  static const String appName = 'HireSense';
  static const String appTagline = 'TechHire AI';
  static const String storageBox = 'hiresense';

  // SharedPreferences keys
  static const String keyAutoplayAudio = 'autoplay_audio';
  static const String keyAudioPacing = 'audio_pacing';
  static const String keyStaffTierGrading = 'staff_tier_grading';
  static const String keyAnonymizeCv = 'anonymize_cv';
  static const String keyInterviewerVoice = 'interviewer_voice';
  static const String keyIsLoggedIn = 'is_logged_in';

  static const Duration mockLatency = Duration(milliseconds: 600);
}
