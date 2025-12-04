// Updated Flutter widget tests for current app structure
// Tests cover CouseApp, HomeScreen, and Coursedetailsscreen behaviors.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:newproject/main.dart';
import 'package:newproject/homescreen.dart';
import 'package:newproject/coursedetailsscreen.dart';
import 'package:newproject/course.dart';

class TestNavigatorObserver extends NavigatorObserver {
  Route<dynamic>? lastPushed;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    lastPushed = route;
    super.didPush(route, previousRoute);
  }
}

void main() {
  testWidgets('MaterialApp config: title, theme, and home widget type', (WidgetTester tester) async {
    await tester.pumpWidget(const CouseApp());

    // Verify MaterialApp exists and has expected configuration
    final materialAppFinder = find.byType(MaterialApp);
    expect(materialAppFinder, findsOneWidget);
    final materialApp = tester.widget<MaterialApp>(materialAppFinder);

    expect(materialApp.title, 'Couse Application');
    expect(materialApp.useInheritedMediaQuery, isTrue);
    expect(materialApp.theme?.primaryColor, Colors.black);
    expect(materialApp.home.runtimeType, HomeScreen);
  });

  testWidgets('HomeScreen renders AppBar title and first course list item', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    // AppBar title
    expect(find.text('Home Screen '), findsOneWidget);

    // First course item should show index and title, and subtitle as desc
    final firstTitleText = ' 1 ${mockCourses.first.title}';
    expect(find.text(firstTitleText), findsOneWidget);
    expect(find.text(mockCourses.first.desc), findsOneWidget);

    // Scroll to reveal the last (10th) item to ensure list builds all items
    final lastTitleText = ' 10 ${mockCourses[9].title}';
    await tester.scrollUntilVisible(find.text(lastTitleText), 400.0);
    expect(find.text(lastTitleText), findsOneWidget);
  });

  testWidgets('Tapping a course navigates to Coursedetailsscreen showing correct details', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    // Tap the first item
    final firstTitleText = ' 1 ${mockCourses.first.title}';
    await tester.tap(find.text(firstTitleText));
    await tester.pumpAndSettle();

    // Verify we are on the details screen with expected content
    expect(find.byType(Coursedetailsscreen), findsOneWidget);
    expect(find.text('couse details screen'), findsOneWidget);
    expect(find.text(mockCourses.first.title), findsOneWidget);
    expect(find.text(mockCourses.first.desc), findsOneWidget);
  });

  testWidgets('Each course item is wrapped in an amber Container decoration', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    // Find any Container with a BoxDecoration with amber color
    final containers = tester.widgetList<Container>(find.byType(Container));
    final hasAmberDecor = containers.any((c) {
      final decor = c.decoration;
      if (decor is BoxDecoration) {
        return decor.color == Colors.amber;
      }
      return false;
    });
    expect(hasAmberDecor, isTrue);
  });

  testWidgets('Navigator pushes a MaterialPageRoute to Coursedetailsscreen on item tap', (WidgetTester tester) async {
    final observer = TestNavigatorObserver();

    await tester.pumpWidget(MaterialApp(
      home: const HomeScreen(),
      navigatorObservers: [observer],
    ));

    // Tap the first item to trigger navigation
    final firstTitleText = ' 1 ${mockCourses.first.title}';
    await tester.tap(find.text(firstTitleText));
    await tester.pumpAndSettle();

    // Verify a route was pushed and the destination is the details screen
    expect(observer.lastPushed, isNotNull);
    expect(observer.lastPushed, isA<MaterialPageRoute<dynamic>>());
    expect(find.byType(Coursedetailsscreen), findsOneWidget);
  });
}
