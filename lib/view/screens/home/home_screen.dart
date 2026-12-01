import 'package:final1/data/models/cvmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/home_controller.dart';
import '../../../core/responsive/responsive_builder.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../widgets/app_card.dart';
import '../../widgets/score_ring.dart';
import '../../widgets/state_views.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  HomeController get controller => Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          final s = controller.state.value;
          final cv = controller.cvAnalysis.value;

          if (s.isLoading && cv == null) return const LoadingStateView();
          if (s.isError && cv == null) {
            return ErrorStateView(
              message: s.message!,
              onRetry: controller.load,
            );
          }
          if (cv == null) {
            return EmptyStateView(
              title: 'No CV analyzed yet'.tr,
              subtitle:
                  'Upload your CV to extract skills and career insights.'.tr,
              actionLabel: 'Upload CV'.tr,
              onAction: controller.openRoleSetup,
            );
          }
          return _CvDashboardBody(cv: cv);
        }),
      ),
    );
  }
}

// ─────────────────────────────── Compact Dashboard ───────────────────────────────

class _CvDashboardBody extends StatefulWidget {
  const _CvDashboardBody({required this.cv});

  final CvAnalysisModel cv;

  @override
  State<_CvDashboardBody> createState() => _CvDashboardBodyState();
}

class _CvDashboardBodyState extends State<_CvDashboardBody> {
  int _selectedTab = 0; // 0: Skills, 1: Experience, 2: Projects & Edu

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    final cv = widget.cv;

    return ResponsiveBuilder(
      builder: (context, constraints, isTablet) {
        final padding = responsivePadding(constraints.maxWidth);

        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: responsiveMaxContentWidth(constraints.maxWidth),
            ),
            child: Padding(
              padding: padding.copyWith(top: 10, bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 1. شريط علوي مضغوط + زر رفع CV جديد
                  _TopHeaderBar(
                    cv: cv,
                    onNewAnalysis: controller.openRoleSetup,
                  ),
                  const SizedBox(height: 12),

                  // 2. بطاقة ملخص المرشح + ScoreRing
                  if (isTablet)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 6,
                          child: _CandidateHeroCard(
                            cv: cv,
                            onStartInterview: controller.openRoleSetup,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(flex: 4, child: _QuickMetricsGrid(cv: cv)),
                      ],
                    )
                  else ...[
                    _CandidateHeroCard(
                      cv: cv,
                      onStartInterview: controller.openRoleSetup,
                    ),
                    const SizedBox(height: 10),
                    _QuickMetricsGrid(cv: cv),
                  ],

                  const SizedBox(height: 12),

                  // 3. شريط التبويبات لتبديل المحتوى بدون Scroll طويل
                  _SectionTabs(
                    selectedIndex: _selectedTab,
                    skillsCount: cv.skills.length,
                    expCount: cv.workExperience.length,
                    projectsCount: cv.projects.length + cv.education.length,
                    onChanged: (i) => setState(() => _selectedTab = i),
                  ),
                  const SizedBox(height: 10),

                  // 4. مساحة العرض المرنة لبيانات الـ CV
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 220),
                      child: _buildTabContent(cv),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTabContent(CvAnalysisModel cv) {
    switch (_selectedTab) {
      case 0:
        return _SkillsTabView(key: const ValueKey('skills'), cv: cv);
      case 1:
        return _ExperienceTabView(key: const ValueKey('exp'), cv: cv);
      default:
        return _ProjectsAndEduTabView(key: const ValueKey('proj'), cv: cv);
    }
  }
}

// ─────────────────────────────── Top Header ───────────────────────────────

class _TopHeaderBar extends StatelessWidget {
  const _TopHeaderBar({required this.cv, required this.onNewAnalysis});

  final CvAnalysisModel cv;
  final VoidCallback onNewAnalysis;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);
    final lang = (cv.extractionMetadata.documentLanguage ?? 'EN').toUpperCase();

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'CV Analysis'.tr,
                style: styles.headlineSmall.copyWith(
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.4,
                ),
              ),
              Text(
                '${'Parsed document'.tr} • $lang (${cv.extractionMetadata.pagesProcessed ?? 1} ${'pages'.tr})',
                style: styles.labelMedium.copyWith(color: colors.textSecondary),
              ),
            ],
          ),
        ),
        OutlinedButton.icon(
          onPressed: onNewAnalysis,
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: colors.border),
            shape: const StadiumBorder(),
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 14,
              vertical: 10,
            ),
          ),
          icon: Icon(
            Icons.upload_file_rounded,
            size: 18,
            color: colors.primary,
          ),
          label: Text(
            'Update CV'.tr,
            style: styles.labelMedium.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────── Hero Card ───────────────────────────────

class _CandidateHeroCard extends StatelessWidget {
  const _CandidateHeroCard({required this.cv, required this.onStartInterview});

  final CvAnalysisModel cv;
  final VoidCallback onStartInterview;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);
    final deep = HSLColor.fromColor(
      colors.shimmer,
    ).withLightness(0.25).toColor();

    final name = cv.personalInformation.fullName ?? 'Candidate'.tr;
    final title = cv.careerInformation.currentJobTitle ?? 'Target Role'.tr;
    final seniority = cv.careerInformation.seniorityLevel ?? '';
    final location = cv.personalInformation.location ?? '';

    return Container(
      padding: const EdgeInsetsDirectional.all(16),
      decoration: BoxDecoration(
        // image: DecorationImage(fit: BoxFit.cover,
        //   image: NetworkImage(
        //     "https://www.cshp.org/resource/resmgr/Images/Stock_Photos/CV-review-image.jpg",
        //   ),
        // ),
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [deep, deep],
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (seniority.isNotEmpty)
                  Container(
                    padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 10,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(35),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      seniority.tr,
                      style: styles.labelSmall.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                const SizedBox(height: 6),
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: styles.titleLarge.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  location.isNotEmpty ? '$title • $location' : title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: styles.bodyMedium.copyWith(
                    color: Colors.white.withAlpha(215),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.black.withAlpha(24),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Theme(
              data: Theme.of(context).copyWith(
                textTheme: Theme.of(context).textTheme.apply(
                  bodyColor: Colors.white,
                  displayColor: Colors.white,
                ),
              ),
              child: ScoreRing(
                progressColor: Colors.white,
                percent: cv.profileStrengthScore.toDouble(),
                label: 'CV Score'.tr,
                size: 100,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────── KPI Strip ───────────────────────────────

class _QuickMetricsGrid extends StatelessWidget {
  const _QuickMetricsGrid({required this.cv});

  final CvAnalysisModel cv;

  @override
  Widget build(BuildContext context) {
    final expYears = cv.careerInformation.totalExperienceYears ?? 0;

    return Row(
      children: [
        Expanded(
          child: _MiniStatCard(
            icon: Icons.work_history_rounded,
            value: '$expYears ${'yrs'.tr}',
            label: 'Experience'.tr,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _MiniStatCard(
            icon: Icons.auto_awesome_rounded,
            value: '${cv.skills.length}',
            label: 'Skills'.tr,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _MiniStatCard(
            icon: Icons.folder_special_rounded,
            value: '${cv.projects.length}',
            label: 'Projects'.tr,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _MiniStatCard(
            icon: Icons.translate_rounded,
            value: '${cv.languages.length}',
            label: 'Languages'.tr,
          ),
        ),
      ],
    );
  }
}

class _MiniStatCard extends StatelessWidget {
  const _MiniStatCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);

    return AppCard(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 8,
        vertical: 10,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: colors.primary),
          const SizedBox(height: 4),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: styles.titleMedium.copyWith(fontWeight: FontWeight.w700),
          ),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: styles.labelSmall.copyWith(color: colors.textSecondary),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────── Tab Switcher ───────────────────────────────

class _SectionTabs extends StatelessWidget {
  const _SectionTabs({
    required this.selectedIndex,
    required this.skillsCount,
    required this.expCount,
    required this.projectsCount,
    required this.onChanged,
  });

  final int selectedIndex;
  final int skillsCount;
  final int expCount;
  final int projectsCount;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);

    final tabs = [
      '${'Skills'.tr} ($skillsCount)',
      '${'Experience'.tr} ($expCount)',
      '${'Projects & Edu'.tr} ($projectsCount)',
    ];

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: colors.progressTrack,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: List.generate(tabs.length, (i) {
          final active = i == selectedIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: active
                      ? Theme.of(context).cardColor
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(
                  tabs[i],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: styles.labelMedium.copyWith(
                    fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                    color: active ? colors.primary : colors.textSecondary,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

// ─────────────────────────────── Tab 1: Skills & Summary ───────────────────────────────

class _SkillsTabView extends StatelessWidget {
  const _SkillsTabView({super.key, required this.cv});

  final CvAnalysisModel cv;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if ((cv.professionalSummary ?? '').isNotEmpty) ...[
            Text(
              'AI Summary'.tr,
              style: styles.labelMedium.copyWith(
                color: colors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              cv.professionalSummary!,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: styles.bodyMedium,
            ),
            Divider(height: 18, color: colors.border),
          ],
          Row(
            children: [
              Text(
                'Extracted Skills'.tr,
                style: styles.labelMedium.copyWith(
                  color: colors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              if (cv.careerInformation.targetJobTitles.isNotEmpty)
                Text(
                  '${'Target'.tr}: ${cv.careerInformation.targetJobTitles.first}',
                  style: styles.labelSmall.copyWith(color: colors.primary),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: cv.skills.map((skill) {
                  return Container(
                    padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: colors.primary.withAlpha(20),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: colors.primary.withAlpha(55)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          skill.name ?? '',
                          style: styles.bodyMedium.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if ((skill.proficiency ?? '').isNotEmpty) ...[
                          const SizedBox(width: 6),
                          Text(
                            '• ${skill.proficiency!.tr}',
                            style: styles.labelSmall.copyWith(
                              color: colors.primary,
                            ),
                          ),
                        ],
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          if (cv.keywords.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              '${'Keywords'.tr}: ${cv.keywords.join(' • ')}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: styles.labelSmall.copyWith(color: colors.textSecondary),
            ),
          ],
        ],
      ),
    );
  }
}

// ─────────────────────────────── Tab 2: Work Experience ───────────────────────────────

class _ExperienceTabView extends StatelessWidget {
  const _ExperienceTabView({super.key, required this.cv});

  final CvAnalysisModel cv;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);

    if (cv.workExperience.isEmpty) {
      return Center(child: Text('No work experience extracted'.tr));
    }

    return AppCard(
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        itemCount: cv.workExperience.length,
        separatorBuilder: (_, __) => Divider(height: 16, color: colors.border),
        itemBuilder: (context, index) {
          final item = cv.workExperience[index];
          final period =
              '${item.startDate ?? ''} - ${item.isCurrent == true ? 'Present'.tr : (item.endDate ?? '')}';

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      item.jobTitle ?? '',
                      style: styles.bodyLarge.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Text(
                    period,
                    style: styles.labelSmall.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                '${item.company ?? ''} ${item.location != null ? '• ${item.location}' : ''}',
                style: styles.bodyMedium.copyWith(color: colors.textSecondary),
              ),
              if (item.achievements.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  '✓ ${item.achievements.first}',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: styles.labelMedium.copyWith(color: colors.textPrimary),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

// ─────────────────────────────── Tab 3: Projects, Education & Languages ───────────────────────────────

class _ProjectsAndEduTabView extends StatelessWidget {
  const _ProjectsAndEduTabView({super.key, required this.cv});

  final CvAnalysisModel cv;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);

    return AppCard(
      child: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          if (cv.projects.isNotEmpty) ...[
            Text(
              'Key Projects'.tr,
              style: styles.labelMedium.copyWith(
                color: colors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            ...cv.projects.map(
              (p) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${p.name ?? ''} ${p.role != null ? '(${p.role})' : ''}',
                      style: styles.bodyLarge.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if ((p.description ?? '').isNotEmpty)
                      Text(
                        p.description!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: styles.bodyMedium.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Divider(height: 16, color: colors.border),
          ],
          if (cv.education.isNotEmpty) ...[
            Text(
              'Education'.tr,
              style: styles.labelMedium.copyWith(
                color: colors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            ...cv.education.map(
              (e) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  '${e.degree ?? ''} • ${e.institution ?? ''} (${e.endDate ?? ''})',
                  style: styles.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            Divider(height: 16, color: colors.border),
          ],
          if (cv.languages.isNotEmpty) ...[
            Text(
              'Languages'.tr,
              style: styles.labelMedium.copyWith(
                color: colors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 12,
              children: cv.languages
                  .map(
                    (l) => Text(
                      '${l.name ?? ''}: ${l.proficiency ?? ''}',
                      style: styles.bodyMedium,
                    ),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}
