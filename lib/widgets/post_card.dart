import 'package:material_ui/material_ui.dart';
import 'package:vicente_application_1/constants.dart';
import 'package:vicente_application_1/widgets/feed_action_button.dart';
import 'package:vicente_application_1/widgets/post_image.dart';
import 'package:vicente_application_1/widgets/profile_avatar.dart';

class PostCard extends StatefulWidget {
  const PostCard({
    super.key,
    this.name = 'Mitya',
    this.postNumber = '01',
    this.date = 'October 11',
    this.description =
        "I don't know what we're doing, but apparently, we're doing it together. "
        "One minute we're minding our own business, and the next we're somehow "
        "caught up in the same chaos. Nobody knows the plan, nobody knows what's "
        "going on, but somehow everyone is committed to making it work. "
        "At this point, we're just going with the flow, trusting each other, "
        "and hoping for the best. Whatever happens next, at least we're all "
        "confused together.",
    this.imageUrl = 'https://i.pinimg.com/736x/90/56/43/905643ce9de034b119d4dbedf672d72f.jpg',
    this.profileImageUrl = currentUserProfileImageUrl,
    this.showPlaceholder = false,
    this.likes = 177,
    this.comments = 42,
    this.shares = 5,
    this.onCommentsPressed,
    this.onTap,
  });

  final String name;
  final String postNumber;
  final String date;
  final String description;
  final String? imageUrl;
  final String profileImageUrl;
  final bool showPlaceholder;
  final int likes;
  final int comments;
  final int shares;
  final VoidCallback? onCommentsPressed;
  final VoidCallback? onTap;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  var _isLiked = false;
  late int _likes;

  @override
  void initState() {
    super.initState();
    _likes = widget.likes;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      color: Colors.white,
      child: InkWell(
        onTap: widget.onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 14, 8, 10),
              child: Row(
                children: [
                  ProfileAvatar(imageUrl: widget.profileImageUrl),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Post #${widget.postNumber} · ${widget.date} · 🌐',
                          style: const TextStyle(
                            color: Colors.black54,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    tooltip: 'More options',
                    icon: const Icon(Icons.more_horiz),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
              child: Text(widget.description),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(14, 0, 14, 12),
              child: Text('#hashtag', style: TextStyle(color: appPrimary)),
            ),
            if (widget.showPlaceholder)
              Container(
                width: double.infinity,
                height: 240,
                color: Colors.grey.shade200,
                child: Icon(
                  Icons.image_outlined,
                  size: 44,
                  color: Colors.grey.shade500,
                ),
              )
            else if (widget.imageUrl != null)
              PostImage(imageUrl: widget.imageUrl),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(
                children: [
                  Icon(
                    Icons.thumb_up,
                    size: 17,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '$_likes',
                    style: const TextStyle(color: Colors.black54),
                  ),
                  const Spacer(),
                  Text(
                    '${widget.comments} Comments  ·  ${widget.shares} Shares',
                    style: const TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, indent: 12, endIndent: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  Expanded(
                    child: FeedActionButton(
                      icon: _isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                      label: 'Like',
                      color: _isLiked
                          ? Theme.of(context).colorScheme.primary
                          : Colors.black54,
                      onPressed: () {
                        setState(() {
                          _isLiked = !_isLiked;
                          _likes += _isLiked ? 1 : -1;
                        });
                      },
                    ),
                  ),
                  Expanded(
                    child: FeedActionButton(
                      icon: Icons.mode_comment_outlined,
                      label: 'Comment',
                      onPressed: widget.onCommentsPressed ?? () {},
                    ),
                  ),
                  Expanded(
                    child: FeedActionButton(
                      icon: Icons.share_outlined,
                      label: 'Share',
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, indent: 12, endIndent: 12),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  ProfileAvatar(
                    imageUrl: currentUserProfileImageUrl,
                    radius: 17,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Write a comment...',
                        isDense: true,
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
