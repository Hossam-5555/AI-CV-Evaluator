import 'package:get/get.dart';

import '../binding/auth_binding.dart';
import '../binding/gap_analysis_binding.dart';
import '../binding/interview_binding.dart';
import '../binding/report_binding.dart';
import '../binding/role_setup_binding.dart';
import '../binding/shell_binding.dart';
import '../../view/screens/auth/login_screen.dart';
import '../../view/screens/auth/signup_screen.dart';
import '../../view/screens/gap_analysis/gap_analysis_screen.dart';
import '../../view/screens/interview/interview_screen.dart';
import '../../view/screens/report/report_screen.dart';
import '../../view/screens/role_setup/role_setup_screen.dart';
import '../../view/screens/shell/shell_screen.dart';
import 'app_routes.dart';

abstract final class AppPages {
  static final pages = <GetPage<dynamic>>[
    GetPage(
      name: AppRoutes.login,
      page: LoginScreen.new,
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.signup,
      page: SignupScreen.new,
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.shell,
      page: ShellScreen.new,
      binding: ShellBinding(),
    ),
    GetPage(
      name: AppRoutes.roleSetup,
      page: RoleSetupScreen.new,
      binding: RoleSetupBinding(),
    ),
    GetPage(
      name: AppRoutes.gapAnalysis,
      page: GapAnalysisScreen.new,
      binding: GapAnalysisBinding(),
    ),
    GetPage(
      name: AppRoutes.interview,
      page: InterviewScreen.new,
      binding: InterviewBinding(),
    ),
    GetPage(
      name: AppRoutes.report,
      page: ReportScreen.new,
      binding: ReportBinding(),
    ),
  ];
}
