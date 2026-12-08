import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vicente_application_1/screens/post_detail_screen.dart';
import 'package:vicente_application_1/widgets/post_image.dart';

void main() {
  testWidgets('post detail displays the post layout and shared widgets', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: PostDetailScreen(
          name: 'Victor Von Doom',
          date: 'October 10, 2023',
          profileImageUrl: '',
          imageUrl: null,
          commentCount: 8,
        ),
      ),
    );

    expect(find.text('Victor Von Doom'), findsNWidgets(2));
    expect(find.byType(PostImage), findsOneWidget);
    expect(find.byIcon(Icons.thumb_up_outlined), findsOneWidget);
    expect(find.text('Like'), findsOneWidget);
    expect(find.text('Comment'), findsOneWidget);
    expect(find.text('Share'), findsOneWidget);
  });
}
