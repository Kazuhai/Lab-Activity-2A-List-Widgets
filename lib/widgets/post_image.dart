import 'package:material_ui/material_ui.dart';
import 'package:vicente_application_1/widgets/image_source.dart';

class PostImage extends StatelessWidget {
  const PostImage({required this.imageUrl, this.height = 280, super.key});

  final String? imageUrl;
  final double height;

  @override
  Widget build(BuildContext context) {
    final imageProvider = imageProviderFor(imageUrl);
    const fallback = ColoredBox(
      color: Color(0xFFE0E0E0),
      child: Center(child: Icon(Icons.image_not_supported_outlined, size: 40)),
    );

    return SizedBox(
      width: double.infinity,
      height: height,
      child: imageProvider == null
          ? fallback
          : Image(
              image: imageProvider,
              fit: BoxFit.contain,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) {
                  return child;
                }
                return const Center(child: CircularProgressIndicator());
              },
              errorBuilder: (context, error, stackTrace) => fallback,
            ),
    );
  }
}
