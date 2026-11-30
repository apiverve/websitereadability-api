/// Response models for the Website Readability API.

/// API Response wrapper.
class WebsitereadabilityResponse {
  final String status;
  final dynamic error;
  final WebsitereadabilityData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  WebsitereadabilityResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory WebsitereadabilityResponse.fromJson(Map<String, dynamic> json) => WebsitereadabilityResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? WebsitereadabilityData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Website Readability API.

class WebsitereadabilityData {
  num? fleschReadingEase;
  String? fleschReadingEaseText;
  num? fleschKincaidGrade;
  num? gunningFog;
  num? colemanLiauIndex;
  num? smogIndex;
  num? automatedReadabilityIndex;
  num? daleChallReadabilityScore;
  String? daleChallReadabilityScoreText;
  num? wordCount;
  num? sentenceCount;
  num? readingTimeMinutes;
  num? averageGradeLevel;
  String? targetAudience;
  String? url;

  WebsitereadabilityData({
    this.fleschReadingEase,
    this.fleschReadingEaseText,
    this.fleschKincaidGrade,
    this.gunningFog,
    this.colemanLiauIndex,
    this.smogIndex,
    this.automatedReadabilityIndex,
    this.daleChallReadabilityScore,
    this.daleChallReadabilityScoreText,
    this.wordCount,
    this.sentenceCount,
    this.readingTimeMinutes,
    this.averageGradeLevel,
    this.targetAudience,
    this.url,
  });

  factory WebsitereadabilityData.fromJson(Map<String, dynamic> json) => WebsitereadabilityData(
      fleschReadingEase: json['fleschReadingEase'],
      fleschReadingEaseText: json['fleschReadingEaseText'],
      fleschKincaidGrade: json['fleschKincaidGrade'],
      gunningFog: json['gunningFog'],
      colemanLiauIndex: json['colemanLiauIndex'],
      smogIndex: json['smogIndex'],
      automatedReadabilityIndex: json['automatedReadabilityIndex'],
      daleChallReadabilityScore: json['daleChallReadabilityScore'],
      daleChallReadabilityScoreText: json['daleChallReadabilityScoreText'],
      wordCount: json['wordCount'],
      sentenceCount: json['sentenceCount'],
      readingTimeMinutes: json['readingTimeMinutes'],
      averageGradeLevel: json['averageGradeLevel'],
      targetAudience: json['targetAudience'],
      url: json['url'],
    );
}

class WebsitereadabilityRequest {
  String url;

  WebsitereadabilityRequest({
    required this.url,
  });

  Map<String, dynamic> toJson() => {
      'url': url,
    };
}
