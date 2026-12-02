import 'package:material_ui/material_ui.dart';
import 'package:vicente_application_1/widgets/image_source.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({required this.imageUrl, this.radius = 22, super.key});

  final String? imageUrl;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final imageProvider = imageProviderFor(imageUrl);
    final fallback = Icon(
      Icons.person,
      size: radius * 1.4,
      color: Colors.grey.shade700,
    );

    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.grey.shade300,
      child: imageProvider == null
          ? fallback
          : ClipOval(
              child: Image(
                image: imageProvider,
                width: radius * 2,
                height: radius * 2,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => fallback,
              ),
            ),
    );
  }
}
