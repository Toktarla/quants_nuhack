class UserProfile {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;
  final int totalDataPoints;
  final int totalChats;
  final DateTime lastActive;
  final List<String> recentTopics;

  const UserProfile({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
    required this.totalDataPoints,
    required this.totalChats,
    required this.lastActive,
    required this.recentTopics,
  });

  factory UserProfile.dummy() {
    return UserProfile(
      id: '1',
      name: 'John Doe',
      email: 'john.doe@example.com',
      avatarUrl: null,
      totalDataPoints: 1247,
      totalChats: 23,
      lastActive: DateTime.now().subtract(const Duration(hours: 2)),
      recentTopics: [
        'Financial Planning',
        'Investment Strategies',
        'Budget Analysis',
        'Market Trends',
      ],
    );
  }
}
