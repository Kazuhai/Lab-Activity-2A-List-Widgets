import 'package:material_ui/material_ui.dart';
import 'package:vicente_application_1/constants.dart';
import 'package:vicente_application_1/screens/notification_screen.dart';
import 'package:vicente_application_1/screens/post_detail_screen.dart';
import 'package:vicente_application_1/screens/profile_screen.dart';
import 'package:vicente_application_1/widgets/post_card.dart';

class NewsfeedScreen extends StatefulWidget {
  const NewsfeedScreen({super.key});

  @override
  State<NewsfeedScreen> createState() => _NewsfeedScreenState();
}

class _NewsfeedScreenState extends State<NewsfeedScreen> {
  int _selectedIndex = 0;

  static const _posts = [
    _Post(
      name: 'Columbina',
      date: 'October 11',
      description:
          "Today's discovery: Sandrone is still grumpy, still bossy, and still my favorite person to annoy. ♡\n\n"
          "I wonder how many times she'll tell me to stop singing today? Hehe. 🌙",
      likes: 100,
      comments: 12,
      shares: 3,
      profileImageUrl: 'https://i.pinimg.com/736x/62/43/2b/62432b5656b6cc5aaae88cf081df154a.jpg',
      imageUrl: 'https://i.pinimg.com/736x/0e/02/68/0e0268e1a25235c6587290cd7f54f30a.jpg',
    ),
    _Post(
      name: 'Mitya',
      date: 'October 12',
      description:
          'One coffee for me, one for Mr. Valeriy, and absolutely no discussions about work for the next thirty minutes.\n\n'
          'What? A scientist deserves a break, and apparently, so does his favorite supervisor. Hehe. ☕',
      likes: 86,
      comments: 8,
      shares: 1,
      imageUrl: 'https://i.pinimg.com/736x/a0/4c/ec/a04cec55a6685e7a9c8280670434693e.jpg',
    ),
    _Post(
      name: 'Childe',
      date: 'October 13',
      description:
          "Oh? You want a fight? Now that's what I'm talking about!\n\n"
          "There's nothing quite like the thrill of facing a worthy opponent. "
          "The rush, the excitement, the moment when both sides give it everything they've got. "
          "Hah, I can already feel my blood boiling!\n\n"
          "So, what are you waiting for? Don't hold back. Show me what you've got!\n\n"
          "After all, a battle is only worth remembering when both sides give it their all.\n\n"
          '— Tartaglia (Childe) ⚔️',
      likes: 177,
      comments: 42,
      shares: 5,
      profileImageUrl: 'https://i.pinimg.com/1200x/06/ae/e8/06aee85bb94e797d64b8356bf2c1906d.jpg',
    ),
    _Post(
      name: 'Sandrone',
      date: 'October 14',
      description:
          'Columbina... must you always appear so unexpectedly? Honestly, I don\'t know how someone so carefree can cause so much trouble.\n\n'
          'I\'ve spent enough time repairing machines and dealing with everyone\'s nonsense. The last thing I need is you humming beside me while I\'m working.\n\n'
          '...Though, I suppose the workshop feels rather quiet when you\'re not around.\n\n'
          'Don\'t misunderstand. I simply got used to your presence. That\'s all.\n\n'
          '— Sandrone ♡',
      likes: 54,
      comments: 6,
      shares: 2,
      profileImageUrl: 'https://i.pinimg.com/736x/99/f2/cd/99f2cd4a29ce880ae5699e08ddb86a13.jpg',
      imageUrl: 'https://i.pinimg.com/474x/60/9d/98/609d984cb1b909e0b01cf1920ab11642.jpg',
    ),
    _Post(
      name: 'Diluc',
      date: 'October 15',
      description:
          'Another quiet night in Mondstadt. The tavern is closing soon, and the streets seem peaceful for now.\n\n'
          'I suppose even the city has its moments of rest. Though I wouldn\'t recommend getting too comfortable. Trouble has a habit of appearing when you least expect it.\n\n'
          'Stay safe out there.',
      likes: 132,
      comments: 19,
      shares: 4,
      profileImageUrl: 'https://i.pinimg.com/736x/94/eb/67/94eb6720356dd235da5f9cf6e6dd823c.jpg',
    ),
    _Post(
      name: 'Kaeya',
      date: 'October 16',
      description:
          'Oh, Diluc? My dear brother is as stubborn as ever. Always so serious, always carrying the weight of Mondstadt on his shoulders. You\'d think he\'d forgotten how to have a little fun.\n\n'
          'Though, I suppose someone has to keep an eye on him. Wouldn\'t want our ever-so-reliable Darknight Hero getting himself into trouble, now would we?\n\n'
          'Hehe. Don\'t tell him I said that.\n\n'
          '— Kaeya Alberich ❄️',
      likes: 73,
      comments: 10,
      shares: 1,
      profileImageUrl: 'https://i.pinimg.com/736x/bb/3a/d4/bb3ad4171f82cfe07e8ebc5533110947.jpg',
    ),
    _Post(
      name: 'Alhaitham',
      date: 'October 17',
      description:
          'Kaveh has been complaining again. Apparently, my habit of pointing out flaws in his arguments is a personal offense.\n\n'
          'I fail to see the problem. If he spent half as much time managing his expenses as he does criticizing my lifestyle, perhaps he wouldn\'t keep asking me for financial assistance.\n\n'
          'Still, the house would be considerably quieter without him.\n\n'
          '...And considerably less interesting, I suppose.',
      likes: 91,
      comments: 14,
      shares: 2,
      profileImageUrl: 'https://i.pinimg.com/736x/9d/12/5d/9d125d760a93ff32b8044563ad98987b.jpg',
      imageUrl: 'https://i.pinimg.com/1200x/5e/6f/a7/5e6fa75c55d9e457b88f43547aab4d5f.jpg',
    ),
    _Post(
      name: 'Venti',
      date: 'October 18',
      description:
          'Ahh, what a lovely day in Mondstadt! The wind is gentle, the sky is clear, and there\'s nothing better than a song shared with good friends.\n\n'
          'I wonder... would anyone be interested in treating this humble bard to a glass of apple juice? Don\'t worry, I\'ll repay you with a song!\n\n'
          'After all, every little breeze carries a story worth singing about. ♪',
      likes: 38,
      comments: 7,
      shares: 0,
      profileImageUrl: 'https://i.pinimg.com/736x/c2/c1/08/c2c1085c7fba390c49c3f13bec538231.jpg',
    ),
    _Post(
      name: 'Kaveh',
      date: 'October 19',
      description:
          'Can someone explain why living with Alhaitham feels like negotiating with a brick wall? I swear, that man has absolutely no understanding of how normal conversations work!\n\n'
          'He keeps correcting my decisions, questioning my designs, and somehow manages to turn every little disagreement into a philosophical debate.\n\n'
          'And yet... he always leaves the house light on when I come home late.\n\n'
          'Not that I\'ve noticed or anything! Anyway, someone please teach that man how to be a little more considerate!',
      likes: 91,
      comments: 14,
      shares: 2,
      profileImageUrl: 'https://i.pinimg.com/736x/f3/e7/22/f3e722b6730fb15dfffcde7264272e14.jpg',
      imageUrl: 'https://i.pinimg.com/1200x/e4/d5/ac/e4d5ac4afd44542137d9d0dcf38c41fd.jpg',
    ),
    _Post(
      name: 'Valeriy',
      date: 'October 20',
      description:
          'Mitya is, without a doubt, one of the most unpredictable individuals I\'ve had the pleasure of working with.\n\n'
          'He has a remarkable talent for turning even the simplest task into an unexpected adventure. I\'ve reminded him countless times to follow protocol, yet somehow, he always finds a reason to do things his own way.\n\n'
          'Still, I cannot deny that his enthusiasm brings a certain liveliness to otherwise ordinary days.\n\n'
          'Just don\'t let him know I said that. He already has enough confidence as it is.',
      likes: 86,
      comments: 8,
      shares: 1,
      profileImageUrl: 'https://i.pinimg.com/736x/b3/96/4e/b3964e44a9993166d9723e0fdb7cc269.jpg',
      imageUrl: 'https://i.pinimg.com/736x/c4/28/af/c428af5ba6df60b599bcc603472c9544.jpg',
    ),
  ];

  static const _titles = [appName, 'Notifications', currentUserName];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: appDarkPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        toolbarHeight: 56,
        title: Text(
          _selectedIndex == 1
              ? 'Notifications (${NotificationScreen.notificationCount})'
              : _titles[_selectedIndex],
          style: TextStyle(
            color: _selectedIndex == 2
                ? facebookBlue
                : _selectedIndex == 1
                ? appDarkPrimary
                : appPrimary,
            fontSize: _selectedIndex == 0 ? 28 : 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: _selectedIndex == 0
            ? [
                IconButton(
                  onPressed: () {},
                  tooltip: 'Search',
                  icon: const Icon(Icons.search, color: Colors.black87),
                ),
                IconButton(
                  onPressed: () {},
                  tooltip: 'Messages',
                  icon: const Icon(Icons.chat_bubble, color: Colors.black87),
                ),
              ]
            : null,
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: _posts.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final post = _posts[index];
              return PostCard(
                name: post.name,
                postNumber: '${index + 1}',
                date: post.date,
                description: post.description,
                profileImageUrl: post.profileImageUrl,
                imageUrl: post.imageUrl,
                showPlaceholder: post.showPlaceholder,
                likes: post.likes,
                comments: post.comments,
                shares: post.shares,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => PostDetailScreen(
                        name: post.name,
                        date: post.date,
                        profileImageUrl: post.profileImageUrl,
                        imageUrl: post.imageUrl,
                        commentCount: post.comments,
                        likeCount: post.likes,
                      ),
                    ),
                  );
                },
                onCommentsPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => PostDetailScreen(
                        name: post.name,
                        date: post.date,
                        profileImageUrl: post.profileImageUrl,
                        imageUrl: post.imageUrl,
                        commentCount: post.comments,
                        likeCount: post.likes,
                      ),
                    ),
                  );
                },
              );
            },
          ),
          const NotificationScreen(),
          const ProfileScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: appPrimary,
        unselectedItemColor: Colors.black54,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        elevation: 8,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class _Post {
  const _Post({
    required this.name,
    required this.date,
    required this.description,
    required this.likes,
    required this.comments,
    required this.shares,
    this.imageUrl,
    this.profileImageUrl = currentUserProfileImageUrl,
  }) : showPlaceholder = false;

  final String name;
  final String date;
  final String description;
  final int likes;
  final int comments;
  final int shares;
  final String? imageUrl;
  final String profileImageUrl;
  final bool showPlaceholder;
}
