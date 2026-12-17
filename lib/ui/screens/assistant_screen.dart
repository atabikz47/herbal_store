import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/assistant_chat.dart';
import '../../models/assistant_reply.dart';
import '../../services/store_api.dart';
import '../../utils/format.dart';
import '../contact_actions.dart';
import '../theme.dart';

class AssistantScreen extends StatefulWidget {
  const AssistantScreen({super.key});

  @override
  State<AssistantScreen> createState() => _AssistantScreenState();
}

class _AssistantScreenState extends State<AssistantScreen> {
  final _input = TextEditingController();
  final _scrollController = ScrollController();
  final _latestReply = GlobalKey();
  final _history = <AssistantMessage>[];
  final List<_ChatEntry> _messages = [
    const _ChatEntry(
      text:
          'Tell me what you are looking for. I can only use the store’s '
          'documented product details and current availability.',
    ),
  ];
  bool _isSending = false;

  @override
  void dispose() {
    _input.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _sendMessage() async {
    final message = _input.text.trim();
    if (message.isEmpty || _isSending) return;

    setState(() {
      _messages.add(_ChatEntry(text: message, isUser: true));
      _input.clear();
      _isSending = true;
    });
    _scrollToLatest();

    try {
      final reply = await context.read<StoreApi>().askAssistant(
        message: message,
        history: List.unmodifiable(_history),
      );
      if (!mounted) return;
      // The function accepts the last two successful exchanges. Failed
      // questions and retry attempts should not become new context.
      _history.add(AssistantMessage(isUser: true, content: message));
      _history.add(AssistantMessage(isUser: false, content: reply.message));
      if (_history.length > 4) _history.removeRange(0, 2);
      setState(() => _messages.add(_ChatEntry.fromReply(reply)));
      _scrollToLatest();
    } on StoreException catch (error) {
      if (!mounted) return;
      if (_input.text.isEmpty) {
        _input.value = TextEditingValue(
          text: message,
          selection: TextSelection.collapsed(offset: message.length),
        );
      }
      setState(
        () => _messages.add(_ChatEntry(text: error.message, isError: true)),
      );
      _scrollToLatest();
    } finally {
      if (mounted) setState(() => _isSending = false);
    }
  }

  void _scrollToLatest() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      final reply = _latestReply.currentContext;
      if (reply != null) {
        // A single response with several product cards may be taller than
        // the viewport. Start at the first result instead of the last card.
        Scrollable.ensureVisible(
          reply,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
        );
        return;
      }
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Herbal assistant'),
            Text(
              'Store products, sourced from our catalogue',
              style: TextStyle(color: AppColors.muted, fontSize: 12),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Consult a professional on WhatsApp',
            onPressed: () => openDoctorWhatsApp(context),
            icon: const Icon(Icons.chat_rounded),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              itemCount: _messages.length + (_isSending ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _messages.length) {
                  return const _TypingIndicator();
                }
                return _MessageBubble(
                  key: !_isSending && index == _messages.length - 1
                      ? _latestReply
                      : null,
                  entry: _messages[index],
                );
              },
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text(
              'Don’t share personal or sensitive health details. This '
              'assistant does not provide medical advice.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.muted, fontSize: 11),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _input,
                      minLines: 1,
                      maxLines: 4,
                      maxLength: 1000,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendMessage(),
                      decoration: const InputDecoration(
                        hintText: 'Describe what you’re looking for…',
                        counterText: '',
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    tooltip: 'Send message',
                    onPressed: _isSending ? null : _sendMessage,
                    icon: const Icon(Icons.arrow_upward_rounded),
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.forest,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(50, 50),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatEntry {
  const _ChatEntry({
    required this.text,
    this.isUser = false,
    this.recommendations = const [],
    this.isError = false,
  });

  factory _ChatEntry.fromReply(AssistantReply reply) =>
      _ChatEntry(text: reply.message, recommendations: reply.recommendations);

  final String text;
  final bool isUser;
  final List<AssistantRecommendation> recommendations;
  final bool isError;
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({super.key, required this.entry});

  final _ChatEntry entry;

  @override
  Widget build(BuildContext context) {
    final color = entry.isUser
        ? AppColors.forest
        : entry.isError
        ? AppColors.claySoft
        : Colors.white;
    return Align(
      alignment: entry.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 340),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(AppSpacing.radius),
          border: entry.isUser ? null : Border.all(color: AppColors.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              entry.text,
              style: TextStyle(
                color: entry.isUser ? Colors.white : AppColors.ink,
                height: 1.4,
              ),
            ),
            for (final recommendation in entry.recommendations) ...[
              const SizedBox(height: 10),
              _RecommendationCard(recommendation: recommendation),
            ],
          ],
        ),
      ),
    );
  }
}

class _RecommendationCard extends StatelessWidget {
  const _RecommendationCard({required this.recommendation});

  final AssistantRecommendation recommendation;

  @override
  Widget build(BuildContext context) {
    final product = recommendation.product;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            product.name,
            style: const TextStyle(
              color: AppColors.forest,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (product.packSize.isNotEmpty)
            Text(
              product.packSize,
              style: const TextStyle(color: AppColors.muted, fontSize: 12),
            ),
          const SizedBox(height: 4),
          Text(
            formatRupees(product.price!),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Text(
            'Why it may match',
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            '“${recommendation.evidence}”',
            style: const TextStyle(fontSize: 13, height: 1.4),
          ),
          const SizedBox(height: 8),
          const Text(
            'Full store description',
            style: TextStyle(
              color: AppColors.muted,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            product.description,
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 11,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Store information only · Not medical advice',
            style: TextStyle(color: AppColors.muted, fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class _TypingIndicator extends StatelessWidget {
  const _TypingIndicator();

  @override
  Widget build(BuildContext context) {
    return const Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.only(bottom: 12),
        child: SizedBox(
          width: 22,
          height: 22,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      ),
    );
  }
}
