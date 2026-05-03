import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:myprofile_app/main.dart';

void main() {
  testWidgets('Profile screen displays personal information', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyProfileApp());

    expect(find.text('MOHAMAD ISKANDAR\nBIN MD JAEH'), findsOneWidget);
    expect(find.text('STUDENT'), findsOneWidget);
    expect(find.text('DATE OF BIRTH'), findsOneWidget);
    expect(find.text('LOCATION'), findsOneWidget);
    expect(find.text('11 MARCH 2004'), findsOneWidget);
    expect(find.text('JOHOR, Malaysia'), findsOneWidget);
    expect(find.text('CONNECT WITH IZZ'), findsOneWidget);
    expect(find.byIcon(Icons.email_outlined), findsOneWidget);
    expect(find.byIcon(Icons.phone_outlined), findsOneWidget);
    expect(find.byIcon(Icons.photo_camera_outlined), findsOneWidget);
    expect(find.text('FAVOURITES'), findsOneWidget);
    expect(find.byIcon(Icons.music_note_outlined), findsOneWidget);
    expect(find.byIcon(Icons.sports_soccer_outlined), findsOneWidget);

    expect(find.text('LinkedIn'), findsNothing);
    expect(find.text('ABOUT ME / BIO'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.email_outlined));
    await tester.pumpAndSettle();

    expect(find.text('m.iskndr@icloud.com'), findsOneWidget);
    expect(find.text('Send email'), findsOneWidget);
    expect(find.text('Close'), findsOneWidget);

    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.music_note_outlined));
    await tester.pumpAndSettle();

    expect(
      find.text('https://youtu.be/YQ-qToZUybM?si=t4n2SEYQctYd2K0r'),
      findsOneWidget,
    );
    expect(find.text('Close'), findsOneWidget);

    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.sports_soccer_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Futsal'), findsOneWidget);
    expect(find.text('Volleyball'), findsOneWidget);
    expect(find.text('Soccer'), findsOneWidget);
    expect(find.text('Close'), findsOneWidget);
  });
}
