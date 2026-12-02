// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vicente_application_1/constants.dart';

import 'package:vicente_application_1/main.dart';

void main() {
  testWidgets('Newsfeed app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();

    expect(find.text('Facebook'), findsOneWidget);
    expect(find.byTooltip('Search'), findsOneWidget);
    expect(find.byTooltip('Messages'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);

    await tester.tap(find.text('Notifications'));
    await tester.pumpAndSettle();

    expect(find.text('Notifications (20)'), findsOneWidget);
    expect(find.text('Notifications'), findsWidgets);
    expect(find.text('Post: Sample Post'), findsOneWidget);
    expect(find.text('Maya Dizon'), findsNothing);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    final profileAppBar = tester.widget<AppBar>(find.byType(AppBar));
    expect(profileAppBar.backgroundColor, Colors.white);
    expect((profileAppBar.title! as Text).style!.color, facebookBlue);
    expect(find.text('Profile'), findsWidgets);
    expect(find.text('Mitya'), findsWidgets);
    expect(find.text('Posts'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
    expect(find.text('Photos'), findsOneWidget);
    expect(
      find.textContaining('One coffee for me, one for Mr. Valeriy'),
      findsOneWidget,
    );

    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();

    expect(find.text('Fatui Operative'), findsOneWidget);
    expect(find.text('Snezhnayan Academy'), findsOneWidget);
    expect(find.text('Reading and Chess'), findsOneWidget);

    await tester.tap(find.text('Photos'));
    await tester.pumpAndSettle();

    final photosGrid = tester.widget<GridView>(find.byType(GridView));
    expect(
      (photosGrid.childrenDelegate as SliverChildListDelegate).children,
      hasLength(6),
    );
  });
}
