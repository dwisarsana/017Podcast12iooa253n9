import 'dart:convert';

class StudioSettings {
  final String appearanceMode; // "Creator Dark", "Broadcast Light", "Neon Podcast"
  final String animationLevel; // "Subtle", "Balanced", "Dynamic"
  final bool hapticsEnabled;

  StudioSettings({
    this.appearanceMode = 'Creator Dark',
    this.animationLevel = 'Balanced',
    this.hapticsEnabled = true,
  });

  StudioSettings copyWith({
    String? appearanceMode,
    String? animationLevel,
    bool? hapticsEnabled,
  }) {
    return StudioSettings(
      appearanceMode: appearanceMode ?? this.appearanceMode,
      animationLevel: animationLevel ?? this.animationLevel,
      hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'appearanceMode': appearanceMode,
      'animationLevel': animationLevel,
      'hapticsEnabled': hapticsEnabled,
    };
  }

  factory StudioSettings.fromMap(Map<String, dynamic> map) {
    return StudioSettings(
      appearanceMode: map['appearanceMode'] ?? 'Creator Dark',
      animationLevel: map['animationLevel'] ?? 'Balanced',
      hapticsEnabled: map['hapticsEnabled'] ?? true,
    );
  }

  String toJson() => json.encode(toMap());

  factory StudioSettings.fromJson(String source) => StudioSettings.fromMap(json.decode(source));
}
