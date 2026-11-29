import 'package:material_ui/material_ui.dart';
import 'package:vicente_application_1/widgets/notification_widget.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static int get notificationCount => _notifications.length;

  static const _notifications = [
    _Notification(
      imageUrl: 'https://i.pinimg.com/736x/62/43/2b/62432b5656b6cc5aaae88cf081df154a.jpg',
      name: 'Columbina ',
      post: 'Sample Post',
      description: 'Liked your post',
    ),
    _Notification(
      imageUrl: 'https://i.pinimg.com/736x/99/f2/cd/99f2cd4a29ce880ae5699e08ddb86a13.jpg',
      name: 'Sandrone',
      post: 'Kamusta!',
      description: 'Liked your post',
    ),
    _Notification(
      imageUrl: 'https://i.pinimg.com/1200x/06/ae/e8/06aee85bb94e797d64b8356bf2c1906d.jpg',
      name: 'Childe',
      post: 'Coffee break',
      description: 'Commented on your post',
    ),
    _Notification(
      imageUrl: 'https://i.pinimg.com/736x/55/4b/85/554b85b3b5150c46b579186d0ee6ea3e.jpg',
      name: 'Mitya',
      post: 'Weekend plans',
      description: 'Shared your post',
    ),
    _Notification(
      imageUrl: 'https://i.pinimg.com/736x/ce/24/6f/ce246f55da371b5741b26cd6aea01e56.jpg',
      name: 'vodyanista',
      post: 'A little progress',
      description: 'Liked your photo',
    ),
    _Notification(
      imageUrl: 'https://i.pinimg.com/736x/64/c8/7c/64c87c952ed7fe808370129611246050.jpg',
      name: 'Odette',
      post: 'Salamat, friends',
      description: 'Commented: "Totoo!"',
    ),
    _Notification(
      imageUrl: 'https://i.pinimg.com/736x/4a/10/af/4a10af3dbf5315c1dd62b8af63c496e3.jpg',
      name: 'Alyosha',
      post: 'Sunday reset',
      description: 'Shared your post',
    ),
    _Notification(
      imageUrl: 'https://i.pinimg.com/736x/b3/96/4e/b3964e44a9993166d9723e0fdb7cc269.jpg',
      name: 'Valeriy',
      post: 'Evening sky',
      description: 'Liked your post',
    ),
    _Notification(
      imageUrl: 'https://i.pinimg.com/736x/f9/78/43/f97843025cda49cd50651d5d4add1f47.jpg',
      name: 'Vesna',
      post: 'One task left',
      description: 'Commented on your post',
    ),
    _Notification(
      imageUrl: 'https://i.pinimg.com/736x/41/fa/ba/41faba0321f3c37361df13eb0ec30cdb.jpg',
      name: 'Father',
      post: 'Merienda time',
      description: 'Liked your post',
    ),
    _Notification(
      imageUrl: 'https://i.pinimg.com/736x/da/a8/ba/daa8ba93b29b1dc046aca60b957a1b36.jpg',
      name: ' Lyney',
      post: 'This week',
      description: 'Liked your post',
    ),
    _Notification(
      imageUrl: 'https://i.pinimg.com/736x/75/04/13/7504136ad9d6d87a7fae4002dadcbfc9.jpg',
      name: 'lynett',
      post: 'Kamusta!',
      description: 'Shared your post',
    ),
    _Notification(
      imageUrl: 'https://i.pinimg.com/736x/c2/c1/08/c2c1085c7fba390c49c3f13bec538231.jpg',
      name: ' Venti',
      post: 'Coffee break',
      description: 'Shared your post',
    ),
    _Notification(
      imageUrl: 'https://i.pinimg.com/736x/55/4b/85/554b85b3b5150c46b579186d0ee6ea3e.jpg',
      name: 'Mitya',
      post: 'Weekend plans',
      description: 'Liked your post',
    ),
    _Notification(
      imageUrl: 'https://i.pinimg.com/736x/8f/07/50/8f07502a7c6a46ceba1be1ae2d199c41.jpg',
      name: 'Zhongli',
      post: 'A little progress',
      description: 'Liked your post',
    ),
    _Notification(
      imageUrl: 'https://i.pinimg.com/736x/94/eb/67/94eb6720356dd235da5f9cf6e6dd823c.jpg',
      name: 'Diluc ',
      post: 'Another quiet night in Mondstadt',
      description: 'Liked your post',
    ),
    _Notification(
      imageUrl: 'https://i.pinimg.com/736x/bb/3a/d4/bb3ad4171f82cfe07e8ebc5533110947.jpg',
      name: 'Kaeya',
      post: 'A playful message for Diluc',
      description: 'Shared your post',
    ),
    _Notification(
      imageUrl: 'https://i.pinimg.com/1200x/6c/cc/66/6ccc6665799950e1d6659d127673c458.jpg',
      name: 'Cyno',
      post: 'Evening sky',
      description: 'Commented on your post',
    ),
    _Notification(
      imageUrl: 'https://i.pinimg.com/736x/f3/e7/22/f3e722b6730fb15dfffcde7264272e14.jpg',
      name: 'Kaveh',
      post: 'One task left',
      description: 'Liked your post',
    ),
    _Notification(
      imageUrl: 'https://i.pinimg.com/736x/9d/12/5d/9d125d760a93ff32b8044563ad98987b.jpg',
      name: 'Alhatiam',
      post: 'Merienda time',
      description: 'Shared your post',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.paddingOf(context).bottom;

    return SafeArea(
      top: false,
      bottom: true,
      child: ListView.separated(
        padding: EdgeInsets.fromLTRB(12, 8, 12, 16 + bottomPadding),
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final notification = _notifications[index];
          return NotificationWidget(
            name: notification.name,
            imageUrl: notification.imageUrl,
            post: notification.post,
            activity: notification.activity,
            description: notification.description,
          );
        },
      ),
    );
  }
}

class _Notification {
  const _Notification({
    required this.name,
    required this.imageUrl,
    required this.post,
    this.activity,
    required this.description,
  });

  final String name;
  final String imageUrl;
  final String post;
  final String? activity;
  final String description;
}
