import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/learnos_colors.dart';
import '../../widgets/lo_buttons.dart';

class CreateCourseScreen extends ConsumerStatefulWidget {
  const CreateCourseScreen({super.key});

  @override
  ConsumerState<CreateCourseScreen> createState() => _CreateCourseScreenState();
}

class _CreateCourseScreenState extends ConsumerState<CreateCourseScreen> {
  int _step = 0;

  static const _steps = ['Details', 'Content', 'Pricing', 'Review'];

  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  String _selectedLevel = 'Beginner';
  String _selectedCategory = 'Development';
  final _priceCtrl = TextEditingController(text: '49.99');
  bool _isFree = false;

  final _sections = <_Section>[
    _Section(title: 'Introduction', lessons: ['Welcome & Overview', 'Setting Up Environment']),
    _Section(title: 'Core Concepts', lessons: ['Fundamentals', 'Advanced Patterns']),
  ];

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _priceCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.lc.surface,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: Container(
                      width: AppDimensions.backButtonSize,
                      height: AppDimensions.backButtonSize,
                      decoration: BoxDecoration(
                        color: AppColors.cardBg,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Icon(Icons.arrow_back_rounded, color: AppColors.textPrimary, size: 18),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text('Create Course', style: AppTextStyles.titleLarge),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Stepper
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _Stepper(steps: _steps, currentStep: _step),
            ),
            const SizedBox(height: 20),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  transitionBuilder: (child, anim) => FadeTransition(opacity: anim, child: child),
                  child: KeyedSubtree(
                    key: ValueKey(_step),
                    child: _buildStep(),
                  ),
                ),
              ),
            ),

            // Bottom buttons
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
              child: Row(
                children: [
                  if (_step > 0) ...[
                    Expanded(
                      child: LOButtonGhost(
                        label: 'Back',
                        onTap: () => setState(() => _step--),
                      ),
                    ),
                    const SizedBox(width: 10),
                  ],
                  Expanded(
                    flex: 2,
                    child: LOButtonViolet(
                      label: _step == _steps.length - 1 ? 'Publish Course' : 'Continue →',
                      onTap: _step == _steps.length - 1 ? _publish : () => setState(() => _step++),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep() {
    return switch (_step) {
      0 => _DetailsStep(titleCtrl: _titleCtrl, descCtrl: _descCtrl, selectedLevel: _selectedLevel, selectedCategory: _selectedCategory, onLevelChanged: (v) => setState(() => _selectedLevel = v), onCategoryChanged: (v) => setState(() => _selectedCategory = v)),
      1 => _ContentStep(sections: _sections, onAddSection: () => setState(() => _sections.add(_Section(title: 'New Section', lessons: []))), onAddLesson: (i) => setState(() => _sections[i].lessons.add('New Lesson'))),
      2 => _PricingStep(priceCtrl: _priceCtrl, isFree: _isFree, onFreeToggle: (v) => setState(() => _isFree = v)),
      _ => _ReviewStep(title: _titleCtrl.text.isEmpty ? 'My Course' : _titleCtrl.text, level: _selectedLevel, category: _selectedCategory, sections: _sections, price: _isFree ? 'Free' : '\$${_priceCtrl.text}'),
    };
  }

  void _publish() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Course published successfully! 🎉'),
        backgroundColor: AppColors.primary,
      ),
    );
    context.pop();
  }
}

class _Section {
  String title;
  List<String> lessons;
  _Section({required this.title, required this.lessons});
}

class _Stepper extends StatelessWidget {
  const _Stepper({required this.steps, required this.currentStep});
  final List<String> steps;
  final int currentStep;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(steps.length, (i) {
        final isDone = i < currentStep;
        final isActive = i == currentStep;
        return Expanded(
          child: Row(
            children: [
              Column(
                children: [
                  Container(
                    width: AppDimensions.stepCircleSize,
                    height: AppDimensions.stepCircleSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isDone ? AppColors.accent : isActive ? AppColors.primary : AppColors.cardBg,
                      border: Border.all(
                        color: isDone ? AppColors.accent : isActive ? AppColors.primary : AppColors.border,
                      ),
                    ),
                    child: Center(
                      child: isDone
                          ? const Icon(Icons.check_rounded, color: AppColors.canvas, size: 14)
                          : Text(
                              '${i + 1}',
                              style: AppTextStyles.inter(11, FontWeight.w700,
                                color: isActive ? Colors.white : AppColors.textMuted,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    steps[i],
                    style: AppTextStyles.inter(9, FontWeight.w500,
                      color: isActive ? AppColors.primaryLight : AppColors.textMuted,
                    ),
                  ),
                ],
              ),
              if (i < steps.length - 1)
                Expanded(
                  child: Container(
                    height: 1,
                    margin: const EdgeInsets.only(bottom: 14),
                    color: i < currentStep ? AppColors.accent : AppColors.border,
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }
}

// Step 1: Details
class _DetailsStep extends StatelessWidget {
  const _DetailsStep({required this.titleCtrl, required this.descCtrl, required this.selectedLevel, required this.selectedCategory, required this.onLevelChanged, required this.onCategoryChanged});
  final TextEditingController titleCtrl;
  final TextEditingController descCtrl;
  final String selectedLevel;
  final String selectedCategory;
  final ValueChanged<String> onLevelChanged;
  final ValueChanged<String> onCategoryChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _FieldLabel('Course Title'),
        _LOField(controller: titleCtrl, hint: 'e.g., Advanced Flutter Development'),
        const SizedBox(height: 14),
        _FieldLabel('Description'),
        _LOField(controller: descCtrl, hint: 'What will students learn?', maxLines: 4),
        const SizedBox(height: 14),
        _FieldLabel('Level'),
        _SegmentPicker(
          options: const ['Beginner', 'Intermediate', 'Advanced'],
          selected: selectedLevel,
          onChanged: onLevelChanged,
        ),
        const SizedBox(height: 14),
        _FieldLabel('Category'),
        _SegmentPicker(
          options: const ['Development', 'Design', 'Business', 'Data Science'],
          selected: selectedCategory,
          onChanged: onCategoryChanged,
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

// Step 2: Content
class _ContentStep extends StatelessWidget {
  const _ContentStep({required this.sections, required this.onAddSection, required this.onAddLesson});
  final List<_Section> sections;
  final VoidCallback onAddSection;
  final ValueChanged<int> onAddLesson;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...sections.asMap().entries.map((e) => _SectionCard(
          index: e.key,
          section: e.value,
          onAddLesson: () => onAddLesson(e.key),
        )),
        const SizedBox(height: 10),
        _DashedAddRow(
          label: '+ Add Section',
          onTap: onAddSection,
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.index, required this.section, required this.onAddLesson});
  final int index;
  final _Section section;
  final VoidCallback onAddLesson;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 20, height: 20,
                decoration: BoxDecoration(
                  color: AppColors.primaryTint20,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Center(
                  child: Text('${index + 1}', style: AppTextStyles.inter(9, FontWeight.w700, color: AppColors.primaryLight)),
                ),
              ),
              const SizedBox(width: 8),
              Text(section.title, style: AppTextStyles.labelSmall),
              const Spacer(),
              Icon(Icons.drag_handle_rounded, color: AppColors.textMuted, size: 18),
            ],
          ),
          const SizedBox(height: 10),
          ...section.lessons.map((lesson) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              children: [
                const SizedBox(width: 28),
                Icon(Icons.play_circle_outline_rounded, color: AppColors.textMuted, size: 14),
                const SizedBox(width: 8),
                Expanded(child: Text(lesson, style: AppTextStyles.bodySmall)),
                Icon(Icons.more_horiz_rounded, color: AppColors.textMuted, size: 16),
              ],
            ),
          )),
          const SizedBox(height: 4),
          _DashedAddRow(label: '+ Add Lesson', onTap: onAddLesson, indent: 28),
        ],
      ),
    );
  }
}

class _DashedAddRow extends StatelessWidget {
  const _DashedAddRow({required this.label, required this.onTap, this.indent = 0});
  final String label;
  final VoidCallback onTap;
  final double indent;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(left: indent),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.primaryTint25, style: BorderStyle.solid, width: 1),
          borderRadius: BorderRadius.circular(10),
          color: AppColors.primaryTint8,
        ),
        child: Center(
          child: Text(label, style: AppTextStyles.inter(12, FontWeight.w600, color: AppColors.primaryLight)),
        ),
      ),
    );
  }
}

// Step 3: Pricing
class _PricingStep extends StatelessWidget {
  const _PricingStep({required this.priceCtrl, required this.isFree, required this.onFreeToggle});
  final TextEditingController priceCtrl;
  final bool isFree;
  final ValueChanged<bool> onFreeToggle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Free toggle
        GestureDetector(
          onTap: () => onFreeToggle(!isFree),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: isFree ? AppColors.accentTint12 : AppColors.cardBg,
              border: Border.all(color: isFree ? AppColors.accentTint30 : AppColors.border),
              borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
            ),
            child: Row(
              children: [
                Container(
                  width: 20, height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isFree ? AppColors.accent : Colors.transparent,
                    border: Border.all(color: isFree ? AppColors.accent : AppColors.border, width: 1.5),
                  ),
                  child: isFree ? const Icon(Icons.check_rounded, color: AppColors.canvas, size: 12) : null,
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Make this course free', style: AppTextStyles.labelSmall),
                    Text('Everyone can enroll for free', style: AppTextStyles.muted),
                  ],
                ),
              ],
            ),
          ),
        ),
        if (!isFree) ...[
          const SizedBox(height: 14),
          _FieldLabel('Price (USD)'),
          _LOField(controller: priceCtrl, hint: '49.99', prefix: '\$ '),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primaryTint8,
              border: Border.all(color: AppColors.primaryTint20),
              borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline_rounded, color: AppColors.primaryLight, size: 16),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'LearnOS takes 20% commission. You keep 80%.',
                    style: AppTextStyles.muted.copyWith(color: AppColors.primaryLight),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 20),
      ],
    );
  }
}

// Step 4: Review
class _ReviewStep extends StatelessWidget {
  const _ReviewStep({required this.title, required this.level, required this.category, required this.sections, required this.price});
  final String title;
  final String level;
  final String category;
  final List<_Section> sections;
  final String price;

  @override
  Widget build(BuildContext context) {
    final totalLessons = sections.fold<int>(0, (sum, s) => sum + s.lessons.length);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Review & Publish', style: AppTextStyles.headlineSmall),
        const SizedBox(height: 4),
        Text('Check your course details before publishing.', style: AppTextStyles.muted),
        const SizedBox(height: 16),
        _ReviewRow(label: 'Title', value: title.isEmpty ? 'Untitled' : title),
        _ReviewRow(label: 'Level', value: level),
        _ReviewRow(label: 'Category', value: category),
        _ReviewRow(label: 'Sections', value: '${sections.length}'),
        _ReviewRow(label: 'Lessons', value: '$totalLessons'),
        _ReviewRow(label: 'Price', value: price),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.accentTint12,
            border: Border.all(color: AppColors.accentTint30),
            borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
          ),
          child: Row(
            children: [
              Icon(Icons.check_circle_outline_rounded, color: AppColors.accent, size: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Ready to publish! Your course will go live immediately.',
                  style: AppTextStyles.muted.copyWith(color: AppColors.accent),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

class _ReviewRow extends StatelessWidget {
  const _ReviewRow({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.muted),
          Text(value, style: AppTextStyles.labelSmall),
        ],
      ),
    );
  }
}

// Shared form widgets
class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(label, style: AppTextStyles.labelXs),
    );
  }
}

class _LOField extends StatelessWidget {
  const _LOField({required this.controller, required this.hint, this.maxLines = 1, this.prefix});
  final TextEditingController controller;
  final String hint;
  final int maxLines;
  final String? prefix;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.fieldBg,
        border: Border.all(color: AppColors.fieldBorder),
        borderRadius: BorderRadius.circular(AppDimensions.radiusField),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      child: Row(
        crossAxisAlignment: maxLines > 1 ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          if (prefix != null) ...[
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(prefix!, style: AppTextStyles.inter(13, FontWeight.w500, color: AppColors.textMuted)),
            ),
          ],
          Expanded(
            child: TextField(
              controller: controller,
              maxLines: maxLines,
              minLines: maxLines > 1 ? 3 : 1,
              style: AppTextStyles.inter(13, FontWeight.w400),
              cursorColor: AppColors.primary,
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: AppTextStyles.inter(13, FontWeight.w400, color: AppColors.textMuted),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SegmentPicker extends StatelessWidget {
  const _SegmentPicker({required this.options, required this.selected, required this.onChanged});
  final List<String> options;
  final String selected;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: options.map((o) {
        final isSelected = o == selected;
        return GestureDetector(
          onTap: () => onChanged(o),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primaryTint20 : AppColors.fieldBg,
              border: Border.all(color: isSelected ? AppColors.primary : AppColors.fieldBorder),
              borderRadius: BorderRadius.circular(AppDimensions.radiusChip),
            ),
            child: Text(
              o,
              style: AppTextStyles.inter(11, FontWeight.w600,
                color: isSelected ? AppColors.primaryLight : AppColors.textMuted,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
