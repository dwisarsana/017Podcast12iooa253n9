import 'dart:convert';

class PodcastProject {
  final String id;
  final String title;
  final String type;
  final double qualityScore;
  final String cameraLevel;
  final DateTime lastModified;
  final String previewImagePath; // mock path
  final String layoutJson; // mock data

  PodcastProject({
    required this.id,
    required this.title,
    required this.type,
    required this.qualityScore,
    required this.cameraLevel,
    required this.lastModified,
    required this.previewImagePath,
    required this.layoutJson,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'type': type,
      'qualityScore': qualityScore,
      'cameraLevel': cameraLevel,
      'lastModified': lastModified.toIso8601String(),
      'previewImagePath': previewImagePath,
      'layoutJson': layoutJson,
    };
  }

  factory PodcastProject.fromMap(Map<String, dynamic> map) {
    return PodcastProject(
      id: map['id'],
      title: map['title'],
      type: map['type'],
      qualityScore: map['qualityScore'],
      cameraLevel: map['cameraLevel'],
      lastModified: DateTime.parse(map['lastModified']),
      previewImagePath: map['previewImagePath'],
      layoutJson: map['layoutJson'],
    );
  }

  String toJson() => json.encode(toMap());

  factory PodcastProject.fromJson(String source) => PodcastProject.fromMap(json.decode(source));
}
