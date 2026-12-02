import 'package:material_ui/material_ui.dart';
import 'package:vicente_application_1/constants.dart';
import 'package:vicente_application_1/widgets/custom_button.dart';
import 'package:vicente_application_1/widgets/image_source.dart';
import 'package:vicente_application_1/widgets/post_card.dart';
import 'package:vicente_application_1/widgets/profile_avatar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const _photoImageUrls = [
    'https://i.pinimg.com/736x/e4/3a/74/e43a747d479c85f365aa45ed0a36cd8e.jpg',
    'https://i.pinimg.com/736x/03/16/e4/0316e444ffb43fc0d10272baee58976e.jpg',
    'https://i.pinimg.com/736x/f4/c3/46/f4c34634d370da3091a3469e7c0cb3c0.jpg',
    'https://i.pinimg.com/736x/79/c4/e0/79c4e0d0266243e6ba5c6df12fad0d9d.jpg',
    'https://i.pinimg.com/1200x/df/36/ad/df36ad58be57d5e31b508aae92bcea87.jpg',
    'https://i.pinimg.com/736x/5b/c9/3a/5bc93aa7a2d437834c54f0127e695571.jpg',
  ];
  static const _photoFallbackColors = [
    appSecondary,
    appPrimary,
    appLightPrimary,
    Color(0xFF90A4AE),
    appSecondary,
    appPrimary,
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 200,
                  child: Image.asset(
                    currentUserCoverImageAsset,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const _CoverFallback();
                    },
                  ),
                ),
                Positioned(
                  bottom: -50,
                  left: 20,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const ProfileAvatar(
                      imageUrl: currentUserProfileImageUrl,
                      radius: 55,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 58),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    currentUserName,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          buttonType: 'filled',
                          buttonName: 'Follow',
                          onPressed: () {},
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: CustomButton(
                          buttonType: 'outlined',
                          buttonName: 'Message',
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              '1M',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Followers',
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              '1',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Following',
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Divider(),
                  const SizedBox(height: 10),
                  TabBar(
                    indicatorColor: appPrimary,
                    labelColor: appDarkPrimary,
                    unselectedLabelColor: Colors.grey,
                    tabs: const [
                      Tab(text: 'Posts'),
                      Tab(text: 'About'),
                      Tab(text: 'Photos'),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 520,
              child: TabBarView(children: [_posts(), _about(), _photos()]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _posts() {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: const [
        PostCard(
          name: currentUserName,
          postNumber: '02',
          date: 'October 12',
          description:
              'One coffee for me, one for Mr. Valeriy, and absolutely no discussions about work for the next thirty minutes.\n\n'
              'What? A scientist deserves a break, and apparently, so does his favorite supervisor. Hehe. ☕',
          imageUrl: 'https://i.pinimg.com/736x/a0/4c/ec/a04cec55a6685e7a9c8280670434693e.jpg',
          likes: 86,
          comments: 8,
          shares: 1,
        ),
      ],
    );
  }

  Widget _about() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        _AboutInfo(
          name: 'Work',
          post: 'Fatui Operative',
          description:
              'Serving under the Tsaritsa and carrying out assigned duties.',
        ),
        SizedBox(height: 16),
        _AboutInfo(
          name: 'Education',
          post: 'Snezhnayan Academy',
          description: 'Trained in strategy, diplomacy, and combat.',
        ),
        SizedBox(height: 16),
        _AboutInfo(
          name: 'Hobbies',
          post: 'Reading and Chess',
          description: 'Enjoying quiet moments, intellectual games, and observing people.',
        ),
      ],
    );
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(8),
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      children: [
        for (var index = 0; index < _photoImageUrls.length; index++)
          _PhotoTile(
            imageUrl: _photoImageUrls[index],
            fallbackColor: _photoFallbackColors[index],
          ),
      ],
    );
  }
}

class _PhotoTile extends StatelessWidget {
  const _PhotoTile({required this.imageUrl, required this.fallbackColor});

  final String imageUrl;
  final Color fallbackColor;

  @override
  Widget build(BuildContext context) {
    final imageProvider = imageProviderFor(imageUrl);
    final fallback = DecoratedBox(
      decoration: BoxDecoration(color: fallbackColor),
      child: const Center(
        child: Icon(Icons.image, size: 48, color: Colors.white),
      ),
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: imageProvider == null
          ? fallback
          : Image(
              image: imageProvider,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) {
                  return child;
                }
                return fallback;
              },
              errorBuilder: (context, error, stackTrace) => fallback,
            ),
    );
  }
}

class _CoverFallback extends StatelessWidget {
  const _CoverFallback();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [appPrimary, appSecondary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
    );
  }
}

class _AboutInfo extends StatelessWidget {
  const _AboutInfo({
    required this.name,
    required this.post,
    required this.description,
  });

  final String name;
  final String post;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          name,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        Text(post),
        Text(description, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}
