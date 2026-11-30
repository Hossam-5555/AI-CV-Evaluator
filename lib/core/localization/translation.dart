import 'package:get/get.dart';

class Mytransilation extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'ar': {
          // App / nav
          'HireSense': 'HireSense',
          'TechHire AI': 'TechHire AI',
          'HS': 'HS',
          'Home': 'الرئيسية',
          'Assess': 'التقييم',
          'History': 'السجل',
          'Profile': 'الملف',
          'Back': 'رجوع',
          'Retry': 'إعادة المحاولة',
          'Refresh': 'تحديث',
          'Share': 'مشاركة',
          'Loading…': 'جاري التحميل…',
          'Error': 'خطأ',
          'Ready': 'جاهز',
          'Configured': 'مُعدّ',
          'Verified': 'موثّق',

          // Auth
          'AI-powered technical interview simulator':
              'محاكي مقابلات تقنية مدعوم بالذكاء الاصطناعي',
          'Welcome back': 'مرحباً بعودتك',
          'Sign in to continue your readiness journey':
              'سجّل الدخول لمتابعة رحلة جاهزيتك',
          'Email': 'البريد الإلكتروني',
          'you@company.com': 'you@company.com',
          'Password': 'كلمة المرور',
          'Sign in': 'تسجيل الدخول',
          "Don't have an account? ": 'ليس لديك حساب؟ ',
          'Sign up': 'إنشاء حساب',
          'Create account': 'إنشاء حساب',
          'Join @appName and calibrate your technical readiness.':
              'انضم إلى @appName واضبط جاهزيتك التقنية.',
          'Full name': 'الاسم الكامل',
          'Alex Rivera': 'Alex Rivera',
          'Already have an account? Sign in': 'لديك حساب بالفعل؟ سجّل الدخول',

          // Home
          'No data yet': 'لا توجد بيانات بعد',
          'Career Readiness Index': 'مؤشر الجاهزية المهنية',
          'Target Role Benchmark': 'معيار الدور المستهدف',
          'Technical readiness, calibrated': 'جاهزية تقنية مضبوطة بدقة',
          'Strong Senior Hire': 'توظيف Senior قوي',
          'System Design': 'تصميم الأنظمة',
          'Concurrency': 'التزامن',
          'Reliability': 'الموثوقية',

          // Role setup
          'Target Role Setup': 'إعداد الدور المستهدف',
          'CV + rubric for gap analysis': 'السيرة + معايير تحليل الفجوات',
          'Role Specification': 'مواصفات الدور',
          'Target Job Title': 'المسمى الوظيفي المستهدف',
          'e.g. Senior Distributed Systems Engineer':
              'مثال: Senior Distributed Systems Engineer',
          'Target Company': 'الشركة المستهدفة',
          'e.g. Stripe': 'مثال: Stripe',
          'Rubric Description': 'وصف المعايير',
          'Key technical constraints and expectations…':
              'القيود والتوقعات التقنية الأساسية…',
          'Evaluation Rigor Level': 'مستوى صرامة التقييم',
          'Analyze Match & Skill Gaps': 'تحليل التوافق وفجوات المهارات',
          'Upload a CV and define the target role. HireSense extracts architecture & concurrency signals, then scores rubric alignment.':
              'ارفع السيرة وحدد الدور المستهدف. يستخرج HireSense إشارات المعمارية والتزامن ثم يقيّم توافق المعايير.',
          'Upload CV (PDF)': 'رفع السيرة (PDF)',
          'Tap to select a PDF resume': 'اضغط لاختيار سيرة PDF',
          'Senior (L5)': 'Senior (L5)',
          'Staff / Principal (L6+)': 'Staff / Principal (L6+)',
          'Founding Architect': 'Founding Architect',
          'Extracted 14 systems architecture & concurrency signals':
              'تم استخراج 14 إشارة لمعمارية الأنظمة والتزامن',
          'Could not analyze match: @error': 'تعذر تحليل التوافق: @error',
          'Failed to load role: @error': 'فشل تحميل الدور: @error',

          // Gap analysis
          'CV Gap Analysis': 'تحليل فجوات السيرة',
          'No skills': 'لا توجد مهارات',
          '@percent% Rubric Alignment': '@percent% توافق المعايير',
          '@count Matched': '@count متطابق',
          '@count Partial': '@count جزئي',
          '@count Gaps': '@count فجوات',
          'No skills in this filter': 'لا مهارات في هذا التصفية',
          'Launch AI Simulation (5 Questions)':
              'بدء محاكاة AI (5 أسئلة)',
          'Extracted Competencies': 'الكفاءات المستخرجة',
          'Select a competency': 'اختر كفاءة',
          'No additional detail.': 'لا تفاصيل إضافية.',
          'All (@count)': 'الكل (@count)',
          'Matched (@count)': 'متطابق (@count)',
          'Partial (@count)': 'جزئي (@count)',
          'Missing Gap (@count)': 'فجوة ناقصة (@count)',
          'Matched': 'متطابق',
          'Partial': 'جزئي',
          'Gaps': 'فجوات',
          'No competencies extracted.': 'لم تُستخرج أي كفاءات.',
          'Failed to load gap analysis: @error':
              'فشل تحميل تحليل الفجوات: @error',
          'Verified Evidence': 'دليل موثّق',
          'Partial Evidence': 'دليل جزئي',
          'Critical Gap': 'فجوة حرجة',

          // Interview
          'AI Technical Simulation': 'محاكاة تقنية بالذكاء الاصطناعي',
          'No questions': 'لا توجد أسئلة',
          'No question': 'لا يوجد سؤال',
          'Question @n of @total': 'سؤال @n من @total',
          'AI Lead Evaluator': 'المقيّم الرئيسي بالذكاء الاصطناعي',
          'Speaking Question @n': 'يقرأ السؤال @n',
          'Finish & View Report': 'إنهاء وعرض التقرير',
          'Next Question': 'السؤال التالي',
          'No questions available.': 'لا توجد أسئلة متاحة.',
          'Failed to load interview: @error': 'فشل تحميل المقابلة: @error',
          '@elapsed / @total': '@elapsed / @total',

          // Report
          'Readiness Report': 'تقرير الجاهزية',
          'No report available': 'لا يتوفر تقرير',
          'Overall Readiness': 'الجاهزية الإجمالية',
          '@percent% Index': '@percent% المؤشر',
          'Confidence: High (@label)': 'الثقة: عالية (@label)',
          'Competency Rubric Matrix': 'مصفوفة معايير الكفاءات',
          'Evidence Verification Audit': 'تدقيق التحقق من الأدلة',
          'Failed to load report: @error': 'فشل تحميل التقرير: @error',
          'Report sharing will be available soon.':
              'مشاركة التقرير ستكون متاحة قريباً.',
          'Staff Benchmark': 'معيار Staff',
          'Validated': 'مُتحقق',
          'System Architecture & Modularity': 'معمارية الأنظمة والوحدات',
          'Clear ownership of modular service boundaries.':
              'ملكية واضحة لحدود الخدمات المعيارية.',
          'Distributed Concurrency & Locks': 'التزامن الموزع والأقفال',
          'Solid locking strategies; deepen partition edge cases.':
              'استراتيجيات قفل قوية؛ عمّق حالات حدود التقسيم.',
          'Partition Reliability & Failover': 'موثوقية التقسيم والتحويل',
          'Strong failover narrative with measurable SLIs.':
              'سرد تحويل قوي مع مؤشرات SLI قابلة للقياس.',
          'Distributed Consensus': 'الإجماع الموزع',
          'Strong CV evidence in production consensus systems.':
              'دليل قوي في السيرة على أنظمة إجماع إنتاجية.',
          'Postgres Concurrency': 'تزامن Postgres',
          'Partial evidence — deepen lock starvation mitigations.':
              'دليل جزئي — عمّق تخفيف تجويع الأقفال.',
          'Raft Partition Healing': 'معالجة تقسيم Raft',
          'Critical gap flagged during simulation Q4.':
              'فجوة حرجة رُصدت أثناء المحاكاة السؤال 4.',
          'Gap': 'فجوة',

          // History
          'No history yet': 'لا يوجد سجل بعد',
          'Assessment History': 'سجل التقييمات',
          'Longitudinal Technical Readiness': 'جاهزية تقنية طولية',
          'Completed Simulations': 'المحاكاة المكتملة',
          '30-DAY READINESS TREND': 'اتجاه الجاهزية لـ 30 يوماً',
          '@score% latest score': '@score% آخر نتيجة',
          'Total Sessions': 'إجمالي الجلسات',
          'Historical Avg': 'المتوسط التاريخي',
          'Benchmark Tier': 'مستوى المعيار',
          'No completed simulations yet.': 'لا محاكاة مكتملة بعد.',
          'Failed to load history: @error': 'فشل تحميل السجل: @error',
          'Arch: @arch%  Conc: @conc%  Rel: @rel%':
              'معمارية: @arch%  تزامن: @conc%  موثوقية: @rel%',
          '@company • @date': '@company • @date',
          'L6 / Senior Benchmark Tier': 'L6 / معيار Senior',
          '@percent% Readiness': '@percent% جاهزية',

          // Profile / settings
          'No profile': 'لا يوجد ملف',
          'Verified Calibration · @count Benchmarks Logged':
              'معايرة موثّقة · @count معيار مسجّل',
          'AI Audio & Interview Voice': 'صوت الذكاء الاصطناعي والمقابلة',
          'Interviewer Voice': 'صوت المقابل',
          'Autoplay Question Audio': 'تشغيل صوت السؤال تلقائياً',
          'Play AI voice when a question loads':
              'تشغيل صوت AI عند تحميل السؤال',
          'Audio Pacing': 'سرعة الصوت',
          'Rigor & Benchmark Sensitivity': 'الصرامة وحساسية المعيار',
          'Staff+ Tier Grading': 'تقييم مستوى Staff+',
          'Score penalizes unmitigated distributed failure modes.':
              'الدرجة تعاقب أنماط الفشل الموزع غير المعالجة.',
          'Anonymize CV Metadata': 'إخفاء بيانات السيرة',
          'Strip name and contact before analysis.':
              'إزالة الاسم وبيانات التواصل قبل التحليل.',
          'Sign out': 'تسجيل الخروج',
          'Profile & Settings': 'الملف والإعدادات',
          'Engineering calibration & AI audio':
              'معايرة هندسية وصوت الذكاء الاصطناعي',
          'Failed to load profile: ': 'فشل تحميل الملف',
          'Failed to load profile: @error': 'فشل تحميل الملف: @error',
          'Failed to load dashboard: @error':
              'فشل تحميل لوحة التحكم: @error',
          'Language': 'اللغة',
          'Theme': 'المظهر',
          'System': 'النظام',
          'Light': 'فاتح',
          'Dark': 'داكن',
          'English': 'English',
          'العربية': 'العربية',
          'Appearance & Locale': 'المظهر واللغة',
          'Choose Language': 'اختر اللغة',
          'App language and layout direction':
              'لغة التطبيق واتجاه الواجهة',
          'Follow device, light, or dark':
              'اتبع الجهاز أو الفاتح أو الداكن',

          // Voices
          'Staff Evaluator (Analytical & Rigorous)':
              'مقيّم Staff (تحليلي وصارم)',
          'Principal Interviewer (Systems Deep-Dive)':
              'مقابل Principal (تعمق في الأنظمة)',
          'Friendly Coach (Supportive & Clear)':
              'مدرب ودود (داعم وواضح)',

          // Mock roles / companies / labels
          'Senior Distributed Systems Engineer':
              'Senior Distributed Systems Engineer',
          'Staff Distributed Systems Engineer':
              'Staff Distributed Systems Engineer',
          'Staff / L6+': 'Staff / L6+',
          'Staff Mobile Architect': 'Staff Mobile Architect',
          'Platform Reliability Lead': 'Platform Reliability Lead',
          'Observability Platform Lead': 'Observability Platform Lead',
          'Distributed Systems Engineer': 'Distributed Systems Engineer',
          'Payments Infrastructure': 'Payments Infrastructure',
          'Stripe': 'Stripe',
          'Uber': 'Uber',
          'Datadog': 'Datadog',
          'Meta': 'Meta',
          '28 Apr': '٢٨ أبريل',
          '22 Apr': '٢٢ أبريل',
          '15 Apr': '١٥ أبريل',
          '08 Apr': '٨ أبريل',
          'Scale core payment transaction ledger under peak load.':
              'توسيع دفتر معاملات الدفع تحت ذروة الحمل.',
          'Scale core payment transaction ledger; design for multi-region failover, idempotent writes, and sub-50ms p99 under peak load.':
              'توسيع دفتر معاملات الدفع؛ تصميم للتحويل متعدد المناطق وكتابات idempotent وp99 أقل من 50ms تحت الذروة.',

          // Gap skill titles / summaries
          'Event-Driven Architecture': 'Event-Driven Architecture',
          'Kafka + outbox patterns documented in recent roles.':
              'أنماط Kafka + outbox موثّقة في الأدوار الأخيرة.',
          'Multi-Region Failover': 'Multi-Region Failover',
          'Active-active design ownership at prior employer.':
              'ملكية تصميم active-active لدى صاحب العمل السابق.',
          'Postgres Concurrency & Locking Internals':
              'Postgres Concurrency & Locking Internals',
          'Mentions MVCC; missing lock starvation mitigations.':
              'يذكر MVCC؛ يفتقد تخفيف تجويع الأقفال.',
          'Idempotent Payment Pipelines': 'Idempotent Payment Pipelines',
          'Some retry logic; no ledger-level idempotency keys.':
              'منطق إعادة محاولة جزئي؛ بلا مفاتيح idempotency على مستوى الدفتر.',
          'Backpressure & Rate Limiting': 'Backpressure & Rate Limiting',
          'Gateway limits only; no queue-depth shedding.':
              'حدود البوابة فقط؛ بلا تفريغ عمق الطابور.',
          'Raft Cluster Partition Healing': 'Raft Cluster Partition Healing',
          'No evidence of partition healing playbooks.':
              'لا دليل على أدلة معالجة التقسيم.',
          'Chaos Experiment Ownership': 'Chaos Experiment Ownership',
          'No chaos / fault-injection ownership listed.':
              'لا ملكية لتجارب chaos / fault-injection.',

          // Interview categories
          'System Architecture': 'معمارية الأنظمة',
          'Concurrency & Locking': 'التزامن والأقفال',
          'Distributed Systems': 'الأنظمة الموزعة',
          'Observability': 'المراقبة',

          // Interview prompts
          'How would you design a multi-region payment ledger that guarantees exactly-once credit under network partitions?':
              'كيف تصمم دفتر دفع متعدد المناطق يضمن رصيداً exactly-once تحت تقسيم الشبكة؟',
          'A downstream dependency starts returning 30% 503s. What is your first production-safe mitigation?':
              'تبعية لاحقة بدأت تُرجع 30% من أخطاء 503. ما أول تخفيف آمن للإنتاج؟',
          'How do you prevent cascade table bloat and lock starvation when thousands of workers compete for row-level locks on a hot ledger partition?':
              'كيف تمنع تضخم الجداول وتجويع الأقفال عندما يتنافس آلاف العمال على أقفال صفوف في قسم دفتر ساخن؟',
          'Your Raft cluster loses majority in one AZ. How do you heal without dual-primary risk?':
              'عقد Raft يفقد الأغلبية في AZ واحد. كيف تعالجه دون خطر dual-primary؟',
          'How do you prove a concurrency fix reduced lock wait time in production without flaky dashboards?':
              'كيف تثبت أن إصلاح التزامن قلّل زمن انتظار الأقفال في الإنتاج دون لوحات غير مستقرة؟',
        },
      };
}
