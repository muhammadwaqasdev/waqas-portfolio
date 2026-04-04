import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final portfolioProvider = FutureProvider<PortfolioData>((ref) async {
  final jsonString = await rootBundle.loadString('assets/data/profile.json');
  final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
  return PortfolioData.fromJson(jsonMap);
});

class PortfolioData {
  const PortfolioData({
    required this.name,
    required this.headline,
    required this.heroTitle,
    required this.location,
    required this.photoUrl,
    required this.summary,
    required this.phone,
    required this.email,
    required this.linkedinUrl,
    required this.whatsAppNumber,
    required this.yearsExperience,
    required this.topSkills,
    required this.certifications,
    required this.experience,
    required this.education,
    required this.projects,
  });

  factory PortfolioData.fromJson(Map<String, dynamic> json) {
    return PortfolioData(
      name: json['name'] as String,
      headline: json['headline'] as String,
      heroTitle: json['heroTitle'] as String,
      location: json['location'] as String,
      photoUrl: json['photoUrl'] as String,
      summary: json['summary'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String,
      linkedinUrl: json['linkedinUrl'] as String,
      whatsAppNumber: json['whatsAppNumber'] as String,
      yearsExperience: json['yearsExperience'] as String,
      topSkills: (json['topSkills'] as List<dynamic>).cast<String>(),
      certifications: (json['certifications'] as List<dynamic>).cast<String>(),
      experience: (json['experience'] as List<dynamic>)
          .map((item) => ExperienceItem.fromJson(item as Map<String, dynamic>))
          .toList(),
      education: (json['education'] as List<dynamic>)
          .map((item) => EducationItem.fromJson(item as Map<String, dynamic>))
          .toList(),
      projects: (json['projects'] as List<dynamic>? ?? [])
          .map((item) => ProjectItem.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  final String name;
  final String headline;
  final String heroTitle;
  final String location;
  final String photoUrl;
  final String summary;
  final String phone;
  final String email;
  final String linkedinUrl;
  final String whatsAppNumber;
  final String yearsExperience;
  final List<String> topSkills;
  final List<String> certifications;
  final List<ExperienceItem> experience;
  final List<EducationItem> education;
  final List<ProjectItem> projects;
}

class ExperienceItem {
  const ExperienceItem({
    required this.company,
    required this.role,
    required this.period,
    required this.duration,
    required this.location,
  });

  factory ExperienceItem.fromJson(Map<String, dynamic> json) {
    return ExperienceItem(
      company: json['company'] as String,
      role: json['role'] as String,
      period: json['period'] as String,
      duration: json['duration'] as String,
      location: json['location'] as String,
    );
  }

  final String company;
  final String role;
  final String period;
  final String duration;
  final String location;
}

class EducationItem {
  const EducationItem({
    required this.institution,
    required this.degree,
    required this.period,
  });

  factory EducationItem.fromJson(Map<String, dynamic> json) {
    return EducationItem(
      institution: json['institution'] as String,
      degree: json['degree'] as String,
      period: json['period'] as String,
    );
  }

  final String institution;
  final String degree;
  final String period;
}

class ProjectItem {
  const ProjectItem({
    required this.title,
    required this.summary,
    required this.stack,
    this.link,
  });

  factory ProjectItem.fromJson(Map<String, dynamic> json) {
    return ProjectItem(
      title: json['title'] as String,
      summary: json['summary'] as String,
      stack: (json['stack'] as List<dynamic>).cast<String>(),
      link: json['link'] as String?,
    );
  }

  final String title;
  final String summary;
  final List<String> stack;
  final String? link;
}
