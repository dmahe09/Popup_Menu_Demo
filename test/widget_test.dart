import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:popup_menu_demo/main.dart';

void main() {
  testWidgets('PopupMenuButton widget exists and displays correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame
    await tester.pumpWidget(const PopupMenuDemoApp());

    // Verify the app title appears
    expect(find.text('PopupMenuButton Demo'), findsOneWidget);
    
    // Verify user name appears
    expect(find.text('John Doe'), findsOneWidget);
    
    // Verify post content appears
    expect(find.textContaining('Just finished an amazing Flutter widget presentation'), findsOneWidget);
    
    // Verify the PopupMenuButton icon (more_vert) exists
    expect(find.byIcon(Icons.more_vert), findsOneWidget);
  });

  testWidgets('PopupMenuButton opens and shows menu items', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const PopupMenuDemoApp());

    // Find and tap the PopupMenuButton
    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();

    // Verify all three menu items appear
    expect(find.text('Share Post'), findsOneWidget);
    expect(find.text('Report Post'), findsOneWidget);
    expect(find.text('Delete Post'), findsOneWidget);
  });

  testWidgets('Selecting menu item shows SnackBar', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const PopupMenuDemoApp());

    // Open the popup menu
    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();

    // Tap the "Share Post" option
    await tester.tap(find.text('Share Post'));
    await tester.pumpAndSettle();

    // Verify SnackBar appears with correct message
    expect(find.text('Action: Share selected!'), findsOneWidget);
  });

  testWidgets('Like button toggles state correctly', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const PopupMenuDemoApp());

    // Find the favorite icon button
    final likeButton = find.byIcon(Icons.favorite_border);
    expect(likeButton, findsOneWidget);

    // Tap the like button
    await tester.tap(likeButton);
    await tester.pump();

    // Verify it changes to filled heart
    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border), findsNothing);

    // Verify like count increased
    expect(find.text('125'), findsOneWidget);
  });

  testWidgets('Save button toggles state correctly', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const PopupMenuDemoApp());

    // Find the bookmark icon button
    final saveButton = find.byIcon(Icons.bookmark_border);
    expect(saveButton, findsOneWidget);

    // Tap the save button
    await tester.tap(saveButton);
    await tester.pump();

    // Verify it changes to filled bookmark
    expect(find.byIcon(Icons.bookmark), findsOneWidget);
    expect(find.byIcon(Icons.bookmark_border), findsNothing);
  });

  testWidgets('All menu options trigger correct actions', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const PopupMenuDemoApp());

    // Test "Report Post" option
    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Report Post'));
    await tester.pumpAndSettle();
    expect(find.text('Action: Report selected!'), findsOneWidget);

    // Wait for SnackBar to disappear
    await tester.pump(const Duration(seconds: 3));

    // Test "Delete Post" option
    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete Post'));
    await tester.pumpAndSettle();
    expect(find.text('Action: Delete selected!'), findsOneWidget);
  });

  testWidgets('Post displays all required UI elements', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const PopupMenuDemoApp());

    // Verify avatar exists
    expect(find.text('JD'), findsOneWidget);

    // Verify timestamp exists
    expect(find.text('2 hours ago'), findsOneWidget);

    // Verify demo image container exists
    expect(find.text('Demo Image'), findsOneWidget);

    // Verify comment count exists
    expect(find.text('32'), findsOneWidget);

    // Verify like count exists (before liking)
    expect(find.text('124'), findsOneWidget);
  });
}