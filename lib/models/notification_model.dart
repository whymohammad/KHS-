class NotificationModel {
  final String avatar;
  final String title;
  final String time;

  NotificationModel({
    required this.avatar,
    required this.title,
    required this.time,
  });
}

List<NotificationModel> todayNotificationsList = [
  NotificationModel(
    avatar: 'assets/images/avatar-1.png',
    title:
        'Confirmation: Appointment booked, confirmed, cancelled, rescheduled.',
    time: '9:30 AM',
  ),
  NotificationModel(
    avatar: 'assets/images/avatar-2.png',
    title: 'Special offers, discounts, coupons based on service history.',
    time: '10:02 AM',
  ),
  NotificationModel(
    avatar: 'assets/images/avatar-3.png',
    title:
        'TechniIssue notifications: Unexpected problems encountered, requiring customer contact. cian on the way, service completed, arrival delay.',
    time: '11:59 AM',
  ),
];
