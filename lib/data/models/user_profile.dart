class UserProfile {
  const UserProfile({
    required this.name,
    required this.title,
    required this.tierBadge,
    required this.benchmarksLogged,
    this.avatarUrl,
  });

  final String name;
  final String title;
  final String tierBadge;
  final int benchmarksLogged;
  final String? avatarUrl;
}
