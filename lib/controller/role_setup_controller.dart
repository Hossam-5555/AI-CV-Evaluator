import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../data/models/role_requirements.dart';

class RoleSetupController extends GetxController {
  // TODO: replace with AppRoutes.gapAnalysis from your routes file.
  static const String _gapAnalysisRoute = '/gap-analysis';

  // Controllers for text inputs
  final targetTitleCtrl = TextEditingController();
  final jobDescriptionCtrl = TextEditingController();

  // Reactive state
  final jobDescriptionText = ''.obs;
  final language = Rx<InterviewLanguage>(InterviewLanguage.values.first);
  final isAnalyzing = false.obs;

  // نماذج جاهزة للتجربة السريعة (Mock Sample JDs)
  final Map<String, Map<String, String>> sampleJobDescriptions = {
    'Senior Flutter Developer': {
      'title': 'Senior Flutter Developer',
      'jd': '''We are looking for a Senior Flutter Developer with 4+ years of experience in building scalable cross-platform mobile applications.
Requirements:
- Strong proficiency in Dart, Flutter, and Clean Architecture.
- Deep experience with state management (GetX, Bloc, or Riverpod).
- Experience integrating RESTful APIs, WebSockets, and Firebase services.
- Knowledge of CI/CD pipelines (Fastlane, GitHub Actions) and App Store / Google Play deployment.
- Familiarity with unit/widget testing and performance profiling.'''
    },
    'Backend Node.js Engineer': {
      'title': 'Backend Node.js Engineer',
      'jd': '''Seeking a Backend Engineer to design and maintain high-throughput microservices.
Requirements:
- 3+ years of experience with Node.js, TypeScript, and Express/NestJS.
- Solid understanding of PostgreSQL, MongoDB, and Redis caching.
- Experience with Docker, Kubernetes, and AWS cloud infrastructure.
- Strong knowledge of REST API security, OAuth2, and JWT.'''
    },
    'UI/UX Product Designer': {
      'title': 'UI/UX Product Designer',
      'jd': '''Looking for a Product Designer to craft intuitive mobile and web experiences.
Requirements:
- 3+ years designing end-to-end user flows, wireframes, and interactive prototypes in Figma.
- Strong grasp of Design Systems, accessibility standards, and responsive layouts.
- Experience conducting user research and usability testing.'''
    },
  };

  /// لصق النص مباشرة من الحافظة (Clipboard)
  Future<void> pasteFromClipboard() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text?.trim() ?? '';
    if (text.isNotEmpty) {
      jobDescriptionCtrl.text = text;
      jobDescriptionText.value = text;
    } else {
      Get.snackbar(
        'Clipboard Empty'.tr,
        'Copy a job description first, then tap Paste.'.tr,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
    }
  }

  /// مسح نص وصف الوظيفة والمسمى
  void clearJobDescription() {
    jobDescriptionCtrl.clear();
    jobDescriptionText.value = '';
  }

  /// تعبئة نموذج وظيفة جاهز للتجربة
  void applySampleJd(String key) {
    final sample = sampleJobDescriptions[key];
    if (sample == null) return;
    targetTitleCtrl.text = sample['title'] ?? '';
    jobDescriptionCtrl.text = sample['jd'] ?? '';
    jobDescriptionText.value = sample['jd'] ?? '';
  }

  /// تجهيز البيانات (Payload) لإرسالها للباك إند ومقارنتها مع الـ CV
  Map<String, dynamic> get jobMatchPayload => {
        'target_job_title': targetTitleCtrl.text.trim().isEmpty
            ? null
            : targetTitleCtrl.text.trim(),
        'job_description': jobDescriptionText.value.trim(),
        'interview_language': language.value.name,
      };

  /// إرسال وصف الوظيفة للباك إند والانتقال لصفحة تحليل الفجوات
  Future<void> submitJobDescriptionForMatch() async {
    final jd = jobDescriptionText.value.trim();
    if (jd.length < 30) {
      Get.snackbar(
        'Description too short'.tr,
        'Please paste the full job requirements to get an accurate CV match.'
            .tr,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    isAnalyzing.value = true;
    try {
      // TODO: Send `jobMatchPayload` along with the parsed CV to your Python API:
      // final response = await gapRepository.analyzeMatch(jobMatchPayload);
      await Future.delayed(const Duration(milliseconds: 500));

      Get.toNamed(_gapAnalysisRoute, arguments: jobMatchPayload);
    } finally {
      isAnalyzing.value = false;
    }
  }

  @override
  void onClose() {
    targetTitleCtrl.dispose();
    jobDescriptionCtrl.dispose();
    super.onClose();
  }
}