import 'package:material_ui/material_ui.dart';
import 'package:vicente_application_1/constants.dart';
import 'package:vicente_application_1/widgets/feed_action_button.dart';
import 'package:vicente_application_1/widgets/post_image.dart';
import 'package:vicente_application_1/widgets/profile_avatar.dart';

class PostDetailScreen extends StatefulWidget {
  const PostDetailScreen({
    required this.name,
    required this.date,
    required this.profileImageUrl,
    required this.imageUrl,
    required this.commentCount,
    this.likeCount = 0,
    super.key,
  });

  final String name;
  final String date;
  final String profileImageUrl;
  final String? imageUrl;
  final int commentCount;
  final int likeCount;

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  final _commentController = TextEditingController();
  late int _comments = widget.commentCount;
  late int _likes = widget.likeCount;
  bool _isLiked = false;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _showCommentComposer() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          20,
          16,
          MediaQuery.of(context).viewInsets.bottom + 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Text(
                'Comments ($_comments)',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Row(
              children: [
                const ProfileAvatar(
                  imageUrl: currentUserProfileImageUrl,
                  radius: 18,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _commentController,
                    autofocus: true,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _addComment(context),
                    decoration: InputDecoration(
                      hintText: 'Write a comment...',
                      isDense: true,
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => _addComment(context),
                  tooltip: 'Send comment',
                  color: appPrimary,
                  icon: const Icon(Icons.send),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _addComment(BuildContext sheetContext) {
    if (_commentController.text.trim().isEmpty) return;
    setState(() {
      _comments++;
      _commentController.clear();
    });
    Navigator.of(sheetContext).pop();
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Comment added')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(widget.name),
        backgroundColor: const Color(0xFFFFF8FF),
        foregroundColor: Colors.black87,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PostImage(
                    imageUrl: widget.imageUrl,
                    height: MediaQuery.sizeOf(context).width / 0.79,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 10, 12, 2),
                    child: Row(
                      children: [
                        Icon(Icons.thumb_up, size: 18, color: appPrimary),
                        const SizedBox(width: 6),
                        Text(
                          '$_likes ${_likes == 1 ? 'Like' : 'Likes'}',
                          style: const TextStyle(
                            color: Colors.black54,
                            fontSize: 13,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '$_comments Comments',
                          style: const TextStyle(
                            color: Colors.black54,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 12, 8, 12),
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
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '${widget.date} · 🌐',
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
                ],
              ),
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
                    color: _isLiked ? facebookBlue : Colors.black54,
                    onPressed: () => setState(() {
                      _isLiked = !_isLiked;
                      _likes += _isLiked ? 1 : -1;
                    }),
                  ),
                ),
                Expanded(
                  child: FeedActionButton(
                    icon: Icons.mode_comment_outlined,
                    label: 'Comment',
                    onPressed: _showCommentComposer,
                  ),
                ),
                Expanded(
                  child: FeedActionButton(
                    icon: Icons.share_outlined,
                    label: 'Share',
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Sharing is not available in this demo.',
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
