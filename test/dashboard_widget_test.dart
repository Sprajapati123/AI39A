import 'package:ai39a/profile_screen.dart';
import 'package:ai39a/repository/image_repo.dart';
import 'package:ai39a/repository/image_repo_impl.dart';
import 'package:ai39a/repository/product_repo.dart';
import 'package:ai39a/repository/product_repo_impl.dart';
import 'package:ai39a/view/add_product_screen.dart';
import 'package:ai39a/view/dashboard/dashboard_screen.dart';
import 'package:ai39a/view/dashboard/home_screen.dart';
import 'package:ai39a/viewmodel/image_view_model.dart';
import 'package:ai39a/viewmodel/product_view_model.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
  // fake database (no internet needed)
  late FakeFirebaseFirestore fakeFirestore;

  // runs before every test
  setUp(() {
    fakeFirestore = FakeFirebaseFirestore();
  });

  // same providers as main.dart, but with fake firestore
  Widget makeTestableWidget(Widget screen) {
    return MultiProvider(
      providers: [
        Provider<ProductRepo>(create: (_) => ProductRepoImpl(db: fakeFirestore)),
        ChangeNotifierProvider<ProductViewModel>(
          create: (context) =>
              ProductViewModel(productRepo: context.read<ProductRepo>()),
        ),
        Provider<ImageRepo>(create: (_) => ImageRepoImpl()),
        ChangeNotifierProvider<ImageViewModel>(
          create: (context) =>
              ImageViewModel(imageRepo: context.read<ImageRepo>()),
        ),
      ],
      child: MaterialApp(home: screen),
    );
  }

  group("dashboard screen test", () {
    testWidgets('GIVEN dashboard screen '
        'WHEN screen is opened '
        'THEN bottom navigation and home screen are shown', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(makeTestableWidget(DashboardScreen()));
      await tester.pumpAndSettle();

      expect(find.text("Home"), findsOneWidget);
      expect(find.text("Search"), findsOneWidget);
      expect(find.text("Notifications"), findsOneWidget);
      expect(find.text("Profile"), findsOneWidget);

      expect(find.byType(HomeScreen), findsOneWidget);
    });

    testWidgets('GIVEN dashboard screen '
        'WHEN user press Profile in bottom navigation '
        'THEN profile screen is shown', (WidgetTester tester) async {
      await tester.pumpWidget(makeTestableWidget(DashboardScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.text("Profile"));
      await tester.pumpAndSettle();

      expect(find.byType(ProfileScreen), findsOneWidget);
      expect(find.text("Softwarica"), findsOneWidget);
    });

    testWidgets('GIVEN dashboard screen '
        'WHEN user press Search in bottom navigation '
        'THEN search page is shown', (WidgetTester tester) async {
      await tester.pumpWidget(makeTestableWidget(DashboardScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.text("Search"));
      await tester.pumpAndSettle();

      expect(find.text("1"), findsOneWidget);
      expect(find.byType(HomeScreen), findsNothing);
    });

    testWidgets('GIVEN products are saved in firestore '
        'WHEN dashboard screen is opened '
        'THEN product names are shown on home screen', (
      WidgetTester tester,
    ) async {
      // put 2 products in fake firestore
      await fakeFirestore.collection("product").doc("p1").set({
        "id": "p1",
        "name": "Apple",
        "price": 100.0,
        "description": "Fresh apple",
        "imageUrl": "",
      });
      await fakeFirestore.collection("product").doc("p2").set({
        "id": "p2",
        "name": "Banana",
        "price": 50.0,
        "description": "Yellow banana",
        "imageUrl": "",
      });

      await tester.pumpWidget(makeTestableWidget(DashboardScreen()));

      // product image shows a loading spinner forever in test (no internet),
      // so pumpAndSettle() never finishes. pump() just waits 1 second.
      await tester.pump(Duration(seconds: 1));

      expect(find.text("Apple"), findsOneWidget);
      expect(find.text("Banana"), findsOneWidget);
      expect(find.text("Fresh apple"), findsOneWidget);
    });

    testWidgets('GIVEN dashboard screen '
        'WHEN user press + button '
        'THEN add product screen is opened', (WidgetTester tester) async {
      await tester.pumpWidget(makeTestableWidget(DashboardScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      expect(find.byType(AddProductScreen), findsOneWidget);
    });
  });
}
