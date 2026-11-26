import 'product.dart';

class AssistantRecommendation {
  const AssistantRecommendation({required this.product, required this.evidence});

  final Product product;
  final String evidence;
}

class AssistantReply {
  const AssistantReply({required this.message, this.recommendations = const []});

  factory AssistantReply.fromMap(Map<String, dynamic> map) {
    final message = map['reply'];
    if (message is! String || message.trim().isEmpty) {
      throw const FormatException('Missing assistant reply.');
    }
    final rawRecommendations = map['products'];
    if (rawRecommendations is! List) {
      throw const FormatException('Invalid assistant recommendations.');
    }
    final recommendations = <AssistantRecommendation>[];
    for (final rawRecommendation in rawRecommendations) {
      if (rawRecommendation is! Map<String, dynamic> ||
          rawRecommendation['evidence'] is! String) {
        throw const FormatException('Invalid assistant recommendation.');
      }
      final product = Map<String, dynamic>.from(rawRecommendation)
        ..remove('evidence');
      recommendations.add(
        AssistantRecommendation(
          product: Product.fromMap(product),
          evidence: rawRecommendation['evidence'] as String,
        ),
      );
    }
    return AssistantReply(
      message: message,
      recommendations: recommendations,
    );
  }

  final String message;
  final List<AssistantRecommendation> recommendations;
}
