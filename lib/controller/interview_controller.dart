import 'package:get/get.dart';

import '../core/routes/app_routes.dart';
import '../data/models/interview_question.dart';
import '../data/models/view_state.dart';
import '../data/repositories/interview_repository.dart';

class InterviewController extends GetxController {
  InterviewController({InterviewRepository? repository})
      : _repository = repository ?? InterviewRepository();

  final InterviewRepository _repository;

  final state = const ViewState<List<InterviewQuestion>>.loading().obs;
  final currentIndex = 0.obs;
  final selectedOptionId = RxnString();
  final isPlaying = false.obs;
  final answers = <String, String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    state.value = const ViewState.loading();
    try {
      final questions = await _repository.fetchQuestions();
      if (questions.isEmpty) {
        state.value = ViewState.empty('No questions available.'.tr);
      } else {
        state.value = ViewState.success(questions);
        currentIndex.value = 0;
        selectedOptionId.value = null;
        // TODO: Real TTS wiring — autoplay if profile setting enabled.
      }
    } catch (e) {
      state.value = ViewState.error(
        'Failed to load interview: @error'.trParams({'error': '$e'}),
      );
    }
  }

  InterviewQuestion? get currentQuestion {
    final questions = state.value.data;
    if (questions == null || questions.isEmpty) return null;
    final i = currentIndex.value.clamp(0, questions.length - 1);
    return questions[i];
  }

  double get progress {
    final questions = state.value.data;
    if (questions == null || questions.isEmpty) return 0;
    return (currentIndex.value + 1) / questions.length;
  }

  void selectOption(String optionId) {
    selectedOptionId.value = optionId;
  }

  void togglePlayback() {
    // TODO: Real TTS wiring with flutter_tts — speak current question text.
    isPlaying.toggle();
  }

  Future<void> next() async {
    final question = currentQuestion;
    final optionId = selectedOptionId.value;
    if (question == null || optionId == null) return;

    answers[question.id] = optionId;
    await _repository.submitAnswer(
      questionId: question.id,
      optionId: optionId,
    );

    final questions = state.value.data!;
    if (currentIndex.value >= questions.length - 1) {
      Get.offNamed(AppRoutes.report);
      return;
    }

    currentIndex.value++;
    selectedOptionId.value = answers[questions[currentIndex.value].id];
    isPlaying.value = false;
  }

  void closeInterview() => Get.back();
}
