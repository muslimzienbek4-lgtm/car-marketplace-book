class ActivityItem {
  final String userName;
  final String userImageUrl;
  final String actionText;
  final String timeAgo;

  const ActivityItem({
    required this.userName,
    required this.userImageUrl,
    required this.actionText,
    required this.timeAgo,
  });

  static const List<ActivityItem> samples = [
    ActivityItem(
      userName: 'Arman',
      userImageUrl:
      'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?q=80&w=300&auto=format&fit=crop',
      actionText: 'Saved a Toyota Camry this morning',
      timeAgo: '10 mins ago',
    ),
    ActivityItem(
      userName: 'Aruzhan',
      userImageUrl:
      'https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=300&auto=format&fit=crop',
      actionText: 'Booked a BMW X5 test drive',
      timeAgo: '25 mins ago',
    ),
    ActivityItem(
      userName: 'Dias',
      userImageUrl:
      'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?q=80&w=300&auto=format&fit=crop',
      actionText: 'Compared 3 sedan listings',
      timeAgo: '1 hour ago',
    ),
  ];
}