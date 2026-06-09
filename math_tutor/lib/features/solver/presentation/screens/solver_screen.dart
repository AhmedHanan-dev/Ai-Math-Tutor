import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:math_tutor/core/models/problem_model.dart';
import 'package:math_tutor/core/services/api_service.dart';
import 'package:math_tutor/core/models/solver_mode.dart';
import 'package:math_tutor/core/models/saved_answer.dart';
import 'package:math_tutor/core/providers/saved_answers_provider.dart';
import 'package:provider/provider.dart';

class SolverScreen extends StatefulWidget {
  final SolverMode initialMode;

  const SolverScreen({super.key, required this.initialMode});

  @override
  State<SolverScreen> createState() => _SolverScreenState();
}

class _SolverScreenState extends State<SolverScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _problemController = TextEditingController();
  bool _isProcessing = false;
  MathProblem? _solvedProblem;
  final ApiService _apiService = ApiService();
  final ImagePicker _imagePicker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 3,
      vsync: this,
      initialIndex: widget.initialMode.index,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _problemController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Problem Solver'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.camera_alt), text: 'Camera'),
            Tab(icon: Icon(Icons.upload_file), text: 'Upload'),
            Tab(icon: Icon(Icons.keyboard), text: 'Type'),
          ],
          labelStyle: theme.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildCameraTab(), _buildUploadTab(), _buildTypeTab()],
      ),
    );
  }

  Widget _buildCameraTab() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.camera_alt,
              size: 48,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Point your camera at a math problem',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'The AI will automatically detect and solve it',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color:
                      Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                ),
          ),
          const SizedBox(height: 32),
          FilledButton.icon(
            onPressed: _pickImageFromCamera,
            icon: const Icon(Icons.camera),
            label: const Text('Open Camera'),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadTab() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.upload_file,
              size: 48,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Upload an image or PDF of your problem',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'Supports JPG, PNG, and PDF files',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color:
                      Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                ),
          ),
          const SizedBox(height: 32),
          FilledButton.icon(
            onPressed: _pickFile,
            icon: const Icon(Icons.folder_open),
            label: const Text('Select File'),
          ),
        ],
      ),
    );
  }

  Widget _buildTypeTab() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Problem Input - NO Education Level
          Text(
            'Enter Your Problem',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _problemController,
            maxLines: 5,
            decoration: InputDecoration(
              hintText:
                  'Type or paste your math problem here...\n\nExample: Solve for x: 2x + 5 = 13',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed:
                  _problemController.text.isEmpty ? null : _solveTextProblem,
              icon: _isProcessing
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.psychology),
              label: Text(_isProcessing ? 'Solving...' : 'Solve Problem'),
            ),
          ),

          if (_solvedProblem != null) ...[
            const SizedBox(height: 24),
            Expanded(child: _buildSolutionCard()),
          ],
        ],
      ),
    );
  }

  Widget _buildSolutionCard() {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
        ),
      ),
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_circle,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Solution Found',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          // SAVE BUTTON
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _saveCurrentAnswer(),
              icon: const Icon(Icons.bookmark),
              label: const Text('Save Answer'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.primary,
                side: BorderSide(
                  color: Theme.of(context).colorScheme.primary,
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
          const Divider(height: 32),
          ..._solvedProblem!.steps!.map((step) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: step.isKeyConcept
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context)
                                  .colorScheme
                                  .primary
                                  .withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            '${step.stepNumber}',
                            style: TextStyle(
                              color: step.isKeyConcept
                                  ? Colors.white
                                  : Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              step.title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              step.explanation,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            if (step.latexFormula != null) ...[
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.surface,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  step.latexFormula!,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        fontFamily: 'monospace',
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
          const Divider(height: 32),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.emoji_events,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Final Answer',
                        style:
                            Theme.of(context).textTheme.labelMedium?.copyWith(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                      ),
                      Text(
                        _solvedProblem!.finalAnswer!,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _solveTextProblem() async {
    if (_problemController.text.isEmpty) return;

    setState(() {
      _isProcessing = true;
      _solvedProblem = null;
    });

    try {
      final result = await _apiService.solveText(
        _problemController.text,
        educationLevel: 'high_school', // Default level
      );

      setState(() {
        _isProcessing = false;
        _solvedProblem = _parseApiResponse(result, _problemController.text);
      });
    } catch (e) {
      setState(() {
        _isProcessing = false;
      });
      _showError('Error: $e');
    }
  }

  Future<void> _pickImageFromCamera() async {
    try {
      final XFile? photo =
          await _imagePicker.pickImage(source: ImageSource.camera);
      if (photo == null) return;

      final bytes = await photo.readAsBytes();

      setState(() {
        _isProcessing = true;
        _solvedProblem = null;
      });

      final result = await _apiService.solveImageBytes(
        bytes,
        photo.name,
        educationLevel: 'high_school', // Default level
      );

      setState(() {
        _isProcessing = false;
        _solvedProblem = _parseApiResponse(result, 'Image Problem');
      });
    } catch (e) {
      setState(() {
        _isProcessing = false;
      });
      _showError('Camera error: $e');
    }
  }

  Future<void> _pickFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf'],
        withData: true,
      );

      if (result == null || result.files.single.bytes == null) return;

      final file = result.files.single;
      final bytes = file.bytes!;
      final extension = file.extension?.toLowerCase();

      setState(() {
        _isProcessing = true;
        _solvedProblem = null;
      });

      if (extension == 'pdf') {
        final apiResult = await _apiService.solvePdfBytes(
          bytes,
          file.name,
          educationLevel: 'high_school', // Default level
        );

        final solutions = apiResult['solutions'] as List;
        if (solutions.isNotEmpty) {
          setState(() {
            _isProcessing = false;
            _solvedProblem = _parseApiResponse(solutions[0], 'PDF Problem');
          });
        }
      } else {
        final apiResult = await _apiService.solveImageBytes(
          bytes,
          file.name,
          educationLevel: 'high_school', // Default level
        );

        setState(() {
          _isProcessing = false;
          _solvedProblem = _parseApiResponse(apiResult, 'Image Problem');
        });
      }
    } catch (e) {
      setState(() {
        _isProcessing = false;
      });
      _showError('File error: $e');
    }
  }

  MathProblem _parseApiResponse(
      Map<String, dynamic> result, String originalQuestion) {
    final stepsList = result['steps'] as List? ?? [];

    return MathProblem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      question: originalQuestion,
      category: result['topic'] ?? 'Unknown',
      difficulty: result['difficulty'] ?? 'Unknown',
      timestamp: DateTime.now(),
      finalAnswer: result['answer'] ?? 'No answer',
      steps: stepsList
          .asMap()
          .entries
          .map((entry) => SolutionStep(
                stepNumber: entry.key + 1,
                title: 'Step ${entry.key + 1}',
                explanation: entry.value.toString(),
                latexFormula: entry.key == stepsList.length - 1
                    ? result['formula']
                    : null,
                isKeyConcept:
                    entry.key == 0 || entry.key == stepsList.length - 1,
              ))
          .toList(),
    );
  }

  void _saveCurrentAnswer() {
    if (_solvedProblem == null) return;

    try {
      final savedAnswer = SavedAnswer(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        question: _problemController.text.isNotEmpty
            ? _problemController.text
            : 'Image/PDF Problem',
        topic: _solvedProblem!.category,
        difficulty: _solvedProblem!.difficulty,
        concept: 'AI Generated Solution',
        steps: _solvedProblem!.steps!.map((s) => s.explanation).toList(),
        formula: _solvedProblem!.steps!.lastOrNull?.latexFormula,
        answer: _solvedProblem!.finalAnswer!,
        learningTips: ['Review this solution regularly'],
        savedAt: DateTime.now(),
        educationLevel: 'high_school',
      );

      // Save to provider
      context.read<SavedAnswersProvider>().addAnswer(savedAnswer);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✅ Answer saved successfully!'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );
    } catch (e) {
      _showError('Failed to save: $e');
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.error,
      ),
    );
  }
}
