class AnalyticsModel {
  final int totalBookings;
  final int activeDoctors;
  final List<String> popularSpecializations;
  final double cancellationRate;
  final double revenueGenerated;
  final Map<String, int> feedbackSummary;
  final DateTime generatedAt;

  AnalyticsModel({
    required this.totalBookings,
    required this.activeDoctors,
    required this.popularSpecializations,
    required this.cancellationRate,
    required this.revenueGenerated,
    required this.feedbackSummary,
    required this.generatedAt,
  });

  factory AnalyticsModel.fromJson(Map<String, dynamic> json) {
    return AnalyticsModel(
      totalBookings: json['total_bookings'] ?? 0,
      activeDoctors: json['active_doctors'] ?? 0,
      popularSpecializations: List<String>.from(json['popular_specializations'] ?? []),
      cancellationRate: (json['cancellation_rate'] ?? 0).toDouble(),
      revenueGenerated: (json['revenue_generated'] ?? 0).toDouble(),
      feedbackSummary: Map<String, int>.from(json['feedback_summary'] ?? {'positive': 0, 'neutral': 0, 'negative': 0}),
      generatedAt: json['generated_at'] != null ? DateTime.parse(json['generated_at'].toString()) : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_bookings': totalBookings,
      'active_doctors': activeDoctors,
      'popular_specializations': popularSpecializations,
      'cancellation_rate': cancellationRate,
      'revenue_generated': revenueGenerated,
      'feedback_summary': feedbackSummary,
      'generated_at': generatedAt,
    };
  }
}