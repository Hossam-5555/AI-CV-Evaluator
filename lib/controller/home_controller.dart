import 'package:file_picker/file_picker.dart';
import 'package:final1/data/models/cvmodel.dart';
import 'package:final1/view/widgets/homescreen/buttomshet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/routes/app_routes.dart';
import '../data/models/view_state.dart';
import '../data/repositories/home_repository.dart';

class HomeController extends GetxController {
  HomeController({HomeRepository? repository})
    : _repository = repository ?? HomeRepository();

  final HomeRepository _repository;
/// يفتح الـ bottom sheet، ويرجّع الـ PDF اللي المستخدم اختاره (أو null لو لغى).
Future<void> opensheet() async {
  final file = await showModalBottomSheet<PlatformFile>(
    context: Get.context!,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) =>  CvUploadSheet(),
  );

  if (file == null) return;

  // TODO: احفظ الملف في الـ controller بتاعك، مثلاً:
  // Get.find<RoleController>().setCv(file);
}
  final state = const ViewState<HomeDashboard>.loading().obs;

  @override
  void onInit() {
    super.onInit();
    load();
    loadMockCvAnalysis(); // استبدلها باستدعاء الباك إند لاحقاً
  }

  Future<void> load() async {
    state.value = const ViewState.loading();
    try {
      final data = await _repository.fetchDashboard();
      state.value = ViewState.success(data);
    } catch (e) {
      state.value = ViewState.error(
        'Failed to load dashboard: @error'.trParams({'error': '$e'}),
      );
    }
  }

  void startSimulation() => Get.toNamed(AppRoutes.roleSetup);

  void openReport(String id) =>
      Get.toNamed(AppRoutes.report, arguments: {'simulationId': id});

  void openRoleSetup() => Get.toNamed(AppRoutes.roleSetup);
  // داخل HomeController:
  final Rxn<CvAnalysisModel> cvAnalysis = Rxn<CvAnalysisModel>();

  void loadMockCvAnalysis() {
    cvAnalysis.value = CvAnalysisModel.fromJson({
      "personal_information": {
        "full_name": "Hossam yasser El_monged",
        "email": "ahmed.elshafei@dev.io",
        "phone": "+20 100 555 0192",
        "location": "Cairo, Egypt",
        "linkedin_url": "linkedin.com/in/ahmed-elshafei",
        "github_url": "github.com/ahmed-flutter",
        "portfolio_url": "elshafei.dev",
      },
      "professional_summary":
          "Senior Mobile Engineer with 4+ years building scalable cross-platform apps using Flutter, Clean Architecture, and AI-driven integrations.",
      "career_information": {
        "current_job_title": "Senior Flutter Developer",
        "target_job_titles": ["Mobile Tech Lead", "Staff Flutter Engineer"],
        "seniority_level": "Senior",
        "total_experience_years": 4.5,
      },
      "skills": [
        {
          "name": "Flutter & Dart",
          "category": "Mobile",
          "proficiency": "Expert",
          "evidence": "Led 4 production apps with 500k+ downloads",
        },
        {
          "name": "GetX & Bloc",
          "category": "State Management",
          "proficiency": "Expert",
          "evidence": "Architected reactive state layers",
        },
        {
          "name": "REST & GraphQL",
          "category": "Networking",
          "proficiency": "Advanced",
          "evidence": "Integrated real-time APIs & caching",
        },
        {
          "name": "CI/CD (Fastlane)",
          "category": "DevOps",
          "proficiency": "Intermediate",
          "evidence": "Automated store deployments",
        },
        {
          "name": "Firebase & Supabase",
          "category": "Backend",
          "proficiency": "Advanced",
          "evidence": "Auth, Firestore, Cloud Functions",
        },
      ],
      "languages": [
        {"name": "Arabic", "proficiency": "Native"},
        {"name": "English", "proficiency": "Fluent (C1)"},
      ],
      "work_experience": [
        {
          "job_title": "Senior Flutter Developer",
          "company": "FinTech Solutions MENA",
          "location": "Cairo (Hybrid)",
          "employment_type": "Full-time",
          "start_date": "2023-03",
          "end_date": null,
          "is_current": true,
          "description": "Leading mobile architecture for digital wallet.",
          "responsibilities": ["Code reviews", "Performance optimization"],
          "achievements": ["Reduced app startup time by 42%"],
          "technologies": ["Flutter", "GetX", "WebSockets"],
          "evidence": "Verified from experience section",
        },
        {
          "job_title": "Mobile App Developer",
          "company": "SmartApps Studio",
          "location": "Mansoura",
          "employment_type": "Full-time",
          "start_date": "2021-01",
          "end_date": "2023-02",
          "is_current": false,
          "description": "Developed e-commerce and delivery platforms.",
          "responsibilities": ["UI implementation", "Payment gateway SDKs"],
          "achievements": ["Maintained 99.6% crash-free sessions"],
          "technologies": ["Flutter", "Firebase", "Stripe"],
          "evidence": "Verified from experience section",
        },
      ],
      "education": [
        {
          "degree": "B.Sc. in Computer Science",
          "field_of_study": "Software Engineering",
          "institution": "Mansoura University",
          "education_level": "Bachelor",
          "start_date": "2016",
          "end_date": "2020",
          "grade": "Very Good with Honors",
        },
      ],
      "projects": [
        {
          "name": "HireSense AI",
          "description": "AI-powered CV parser and mock interview assistant.",
          "role": "Lead Mobile Architect",
          "technologies": ["Flutter", "OpenAI API", "GetX"],
          "responsibilities": ["End-to-end mobile architecture"],
          "achievements": ["Sub-200ms UI rendering"],
          "project_url": "github.com/ahmed-flutter/hiresense",
        },
      ],
      "certifications": [
        {
          "name": "Google Associate Android Developer",
          "issuer": "Google",
          "issue_date": "2022-06",
          "expiration_date": null,
          "credential_url": null,
        },
      ],
      "achievements": ["1st Place Hackathon Winner 2022"],
      "publications": [],
      "volunteer_experience": ["GDSC Mobile Track Mentor"],
      "additional_information": [],
      "keywords": ["Clean Architecture", "SOLID", "UI/UX", "Agile", "TDD"],
      "extraction_metadata": {
        "document_language": "en",
        "pages_processed": 2,
        "extraction_warnings": [],
      },
    });
  }
}
