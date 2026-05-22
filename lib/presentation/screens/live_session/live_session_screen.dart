import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_text_styles.dart';

final _chatProvider = StateNotifierProvider<_ChatNotifier, List<_ChatMessage>>((ref) => _ChatNotifier());

class _ChatMessage {
  const _ChatMessage({required this.name, required this.body, required this.mine});
  final String name;
  final String body;
  final bool mine;
}

class _ChatNotifier extends StateNotifier<List<_ChatMessage>> {
  _ChatNotifier() : super(_seedMessages);

  static const _seedMessages = [
    _ChatMessage(name: 'Alex K.', body: 'This is so helpful, thanks!', mine: false),
    _ChatMessage(name: 'Maria L.', body: 'Can you repeat the last part?', mine: false),
    _ChatMessage(name: 'You', body: 'Great question!', mine: true),
    _ChatMessage(name: 'James R.', body: 'Love this session 🔥', mine: false),
  ];

  void send(String text) {
    if (text.trim().isEmpty) return;
    state = [...state, _ChatMessage(name: 'You', body: text.trim(), mine: true)];
  }
}

class LiveSessionScreen extends ConsumerStatefulWidget {
  const LiveSessionScreen({super.key});

  @override
  ConsumerState<LiveSessionScreen> createState() => _LiveSessionScreenState();
}

class _LiveSessionScreenState extends ConsumerState<LiveSessionScreen> {
  bool _isMuted = false;
  bool _isVideoOff = false;
  bool _isChatVisible = true;
  bool _isLiveBlinkVisible = true;
  int _durationSeconds = 0;
  late final Timer _timer;
  late final Timer _blinkTimer;
  final _chatCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();

  static const _participants = [
    (name: 'Ayana J. (Host)', initials: 'A'),
    (name: 'Alex K.', initials: 'AK'),
    (name: 'Maria L.', initials: 'ML'),
    (name: 'James R.', initials: 'JR'),
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => setState(() => _durationSeconds++));
    _blinkTimer = Timer.periodic(const Duration(milliseconds: 700), (_) => setState(() => _isLiveBlinkVisible = !_isLiveBlinkVisible));
  }

  @override
  void dispose() {
    _timer.cancel();
    _blinkTimer.cancel();
    _chatCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  String get _durationLabel {
    final m = _durationSeconds ~/ 60;
    final s = _durationSeconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  void _sendMessage() {
    if (_chatCtrl.text.trim().isEmpty) return;
    ref.read(_chatProvider.notifier).send(_chatCtrl.text);
    _chatCtrl.clear();
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(_scrollCtrl.position.maxScrollExtent, duration: const Duration(milliseconds: 200), curve: Curves.easeOut);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final messages = ref.watch(_chatProvider);

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: const Icon(Icons.close_rounded, color: AppColors.textPrimary, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Advanced Flutter', style: AppTextStyles.labelSmall),
                        Text('Chapter 5 — Live Q&A', style: AppTextStyles.muted),
                      ],
                    ),
                  ),
                  // LIVE indicator
                  AnimatedOpacity(
                    opacity: _isLiveBlinkVisible ? 1 : 0.2,
                    duration: const Duration(milliseconds: 300),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.red,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text('● LIVE', style: AppTextStyles.inter(10, FontWeight.w700, color: Colors.white)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(_durationLabel, style: AppTextStyles.timer),
                  const SizedBox(width: 8),
                  // Chat toggle
                  GestureDetector(
                    onTap: () => setState(() => _isChatVisible = !_isChatVisible),
                    child: Container(
                      width: AppDimensions.liveControlSize,
                      height: AppDimensions.liveControlSize,
                      decoration: BoxDecoration(
                        color: _isChatVisible ? AppColors.primaryTint20 : AppColors.cardBg,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: _isChatVisible ? AppColors.primary : AppColors.border),
                      ),
                      child: Icon(Icons.chat_bubble_outline_rounded, color: _isChatVisible ? AppColors.primaryLight : AppColors.textMuted, size: 18),
                    ),
                  ),
                ],
              ),
            ),

            // Main content
            Expanded(
              child: Row(
                children: [
                  // Video grid
                  Expanded(
                    flex: _isChatVisible ? 3 : 1,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(12, 0, 6, 0),
                      child: GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 0.85,
                        physics: const NeverScrollableScrollPhysics(),
                        children: _participants.asMap().entries.map((e) => _VideoTile(
                          participant: e.value,
                          isHost: e.key == 0,
                          isVideoOff: e.key == 0 && _isVideoOff,
                        )).toList(),
                      ),
                    ),
                  ),

                  // Chat panel
                  if (_isChatVisible) ...[
                    Expanded(
                      flex: 2,
                      child: Container(
                        margin: const EdgeInsets.fromLTRB(6, 0, 12, 0),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          border: Border.all(color: AppColors.border),
                          borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                              child: Row(
                                children: [
                                  Text('Chat', style: AppTextStyles.labelXs),
                                  const SizedBox(width: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: AppColors.primaryTint20,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text('${messages.length}', style: AppTextStyles.notifBadge.copyWith(color: AppColors.primaryLight)),
                                  ),
                                ],
                              ),
                            ),
                            Container(height: 1, color: AppColors.border),
                            Expanded(
                              child: ListView.builder(
                                controller: _scrollCtrl,
                                padding: const EdgeInsets.all(10),
                                itemCount: messages.length,
                                itemBuilder: (_, i) => _ChatBubble(message: messages[i]),
                              ),
                            ),
                            Container(height: 1, color: AppColors.border),
                            Padding(
                              padding: const EdgeInsets.all(8),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      height: 32,
                                      decoration: BoxDecoration(
                                        color: AppColors.fieldBg,
                                        border: Border.all(color: AppColors.fieldBorder),
                                        borderRadius: BorderRadius.circular(AppDimensions.radiusField),
                                      ),
                                      child: TextField(
                                        controller: _chatCtrl,
                                        style: AppTextStyles.chatBody,
                                        cursorColor: AppColors.primary,
                                        decoration: InputDecoration(
                                          hintText: 'Message…',
                                          hintStyle: AppTextStyles.inter(10, FontWeight.w400, color: AppColors.textMuted),
                                          border: InputBorder.none,
                                          contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                        ),
                                        onSubmitted: (_) => _sendMessage(),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  GestureDetector(
                                    onTap: _sendMessage,
                                    child: Container(
                                      width: AppDimensions.sendButtonSize,
                                      height: AppDimensions.sendButtonSize,
                                      decoration: BoxDecoration(
                                        color: AppColors.primary,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: const Icon(Icons.send_rounded, color: Colors.white, size: 16),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            // Controls bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.surface,
                border: const Border(top: BorderSide(color: AppColors.border)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _ControlBtn(
                    icon: _isMuted ? Icons.mic_off_rounded : Icons.mic_rounded,
                    label: _isMuted ? 'Unmute' : 'Mute',
                    isActive: !_isMuted,
                    color: _isMuted ? AppColors.red : null,
                    onTap: () => setState(() => _isMuted = !_isMuted),
                  ),
                  const SizedBox(width: 16),
                  _ControlBtn(
                    icon: _isVideoOff ? Icons.videocam_off_rounded : Icons.videocam_rounded,
                    label: _isVideoOff ? 'Start Video' : 'Stop Video',
                    isActive: !_isVideoOff,
                    color: _isVideoOff ? AppColors.red : null,
                    onTap: () => setState(() => _isVideoOff = !_isVideoOff),
                  ),
                  const SizedBox(width: 16),
                  _ControlBtn(
                    icon: Icons.screen_share_outlined,
                    label: 'Share Screen',
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Screen sharing started'), backgroundColor: AppColors.primary),
                    ),
                  ),
                  const SizedBox(width: 16),
                  _ControlBtn(
                    icon: Icons.people_outline_rounded,
                    label: 'Participants',
                    onTap: () {},
                  ),
                  const SizedBox(width: 24),
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 9),
                      decoration: BoxDecoration(
                        color: AppColors.red,
                        borderRadius: BorderRadius.circular(AppDimensions.radiusButton),
                      ),
                      child: Text('End', style: AppTextStyles.inter(12, FontWeight.w700, color: Colors.white)),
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
}

class _VideoTile extends StatelessWidget {
  const _VideoTile({required this.participant, required this.isHost, required this.isVideoOff});
  final ({String name, String initials}) participant;
  final bool isHost;
  final bool isVideoOff;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        border: Border.all(color: isHost ? AppColors.primary : AppColors.border, width: isHost ? 1.5 : 1),
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
      ),
      child: Stack(
        children: [
          // Video placeholder / avatar
          Center(
            child: isVideoOff
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 44, height: 44,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: AppColors.avatarGradient,
                        ),
                        child: Center(
                          child: Text(participant.initials, style: AppTextStyles.sora(14, FontWeight.w700, color: Colors.white)),
                        ),
                      ),
                    ],
                  )
                : Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: isHost
                            ? const [AppColors.primaryDark, AppColors.primaryDeep]
                            : const [Color(0xFF0D0A1A), Color(0xFF0A0A14)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
                    ),
                    child: Center(
                      child: Text(participant.initials, style: AppTextStyles.sora(18, FontWeight.w700, color: Colors.white.withAlpha(77))),
                    ),
                  ),
          ),

          // Name label
          Positioned(
            left: 8, bottom: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.overlay12,
                borderRadius: BorderRadius.circular(5),
              ),
              child: Text(participant.name, style: AppTextStyles.chatName, maxLines: 1, overflow: TextOverflow.ellipsis),
            ),
          ),

          // Host badge
          if (isHost)
            Positioned(
              top: 8, right: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text('HOST', style: AppTextStyles.inter(8, FontWeight.w700, color: Colors.white)),
              ),
            ),
        ],
      ),
    )
        .animate()
        .fadeIn(delay: Duration(milliseconds: _participantIndex() * 80));
  }

  int _participantIndex() {
    final idx = ['A', 'AK', 'ML', 'JR'].indexOf(participant.initials);
    return idx < 0 ? 0 : idx;
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.message});
  final _ChatMessage message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: message.mine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          if (!message.mine)
            Padding(
              padding: const EdgeInsets.only(left: 2, bottom: 2),
              child: Text(message.name, style: AppTextStyles.chatName.copyWith(color: AppColors.primaryLight)),
            ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            decoration: BoxDecoration(
              color: message.mine ? AppColors.primaryTint25 : AppColors.cardBg,
              border: Border.all(color: message.mine ? AppColors.primaryTint30 : AppColors.border),
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(10),
                topRight: const Radius.circular(10),
                bottomLeft: Radius.circular(message.mine ? 10 : 2),
                bottomRight: Radius.circular(message.mine ? 2 : 10),
              ),
            ),
            child: Text(message.body, style: AppTextStyles.chatBody),
          ),
        ],
      ),
    );
  }
}

class _ControlBtn extends StatelessWidget {
  const _ControlBtn({required this.icon, required this.label, required this.onTap, this.isActive = true, this.color});
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isActive;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final iconColor = color ?? (isActive ? AppColors.textPrimary : AppColors.textMuted);

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: AppDimensions.liveControlSize,
            height: AppDimensions.liveControlSize,
            decoration: BoxDecoration(
              color: color != null ? color!.withAlpha(26) : AppColors.cardBg,
              border: Border.all(color: color ?? AppColors.border),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(height: 4),
          Text(label, style: AppTextStyles.controlLabel.copyWith(color: AppColors.textMuted)),
        ],
      ),
    );
  }
}
