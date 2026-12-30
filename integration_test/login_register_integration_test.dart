import 'package:ai39a/repository/product_repo.dart';
import 'package:ai39a/repository/product_repo_impl.dart';
import 'package:ai39a/repository/user_repo.dart';
import 'package:ai39a/repository/user_repo_impl.dart';
import 'package:ai39a/view/authentication/login_screen.dart';
import 'package:ai39a/view/dashboard/dashboard_screen.dart';
import 'package:ai39a/viewmodel/product_view_model.dart';
import 'package:ai39a/viewmodel/user_view_model.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:provider/provider.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group("login register flow test", () {
    testWidgets('GIVEN login screen '
        'WHEN user registers a new account and then logs in '
        'THEN dashboard screen is shown', (WidgetTester tester) async {
      // fake firebase, so we do not create real accounts
      final mockAuth = MockFirebaseAuth();
      final fakeFirestore = FakeFirebaseFirestore();

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider<UserRepo>(
              create: (_) =>
                  UserRepoImpl(firebaseAuth: mockAuth, db: fakeFirestore),
            ),
            ChangeNotifierProvider<UserViewModel>(
              create: (context) =>
                  UserViewModel(userRepo: context.read<UserRepo>()),
            ),
            Provider<ProductRepo>(
              create: (_) => ProductRepoImpl(db: fakeFirestore),
            ),
            ChangeNotifierProvider<ProductViewModel>(
              create: (context) =>
                  ProductViewModel(productRepo: context.read<ProductRepo>()),
            ),
          ],
          child: MaterialApp(home: LoginScreen()),
        ),
      );

      // go to register screen
      await tester.tap(find.byKey(Key("btnGoToRegister")));
      await tester.pumpAndSettle();
      await Future.delayed(Duration(seconds: 1));

      // fill register form
      await tester.enterText(find.byKey(Key("registerEmail")), "sita@gmail.com");
      await Future.delayed(Duration(seconds: 1));
      await tester.enterText(find.byKey(Key("registerPassword")), "sita12345");
      await Future.delayed(Duration(seconds: 1));
      await tester.enterText(find.byKey(Key("registerName")), "Sita");
      await Future.delayed(Duration(seconds: 1));
      await tester.enterText(find.byKey(Key("registerAddress")), "Kathmandu");
      await Future.delayed(Duration(seconds: 1));
      await tester.enterText(find.byKey(Key("registerContact")), "9800000000");
      await Future.delayed(Duration(seconds: 1));

      // close keyboard, then press register
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(Key("btnRegister")));
      await tester.pumpAndSettle();
      await Future.delayed(Duration(seconds: 2));

      // back on login screen, now login
      await tester.enterText(find.byKey(Key("loginEmail")), "sita@gmail.com");
      await Future.delayed(Duration(seconds: 1));
      await tester.enterText(find.byKey(Key("loginPassword")), "sita12345");
      await Future.delayed(Duration(seconds: 1));

      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(Key("btnLogin")));
      await tester.pumpAndSettle();
      await Future.delayed(Duration(seconds: 2));

      expect(find.byType(DashboardScreen), findsOneWidget);
    });
  });
}
