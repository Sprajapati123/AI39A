import 'package:ai39a/repository/product_repo.dart';
import 'package:ai39a/repository/product_repo_impl.dart';
import 'package:ai39a/repository/user_repo.dart';
import 'package:ai39a/repository/user_repo_impl.dart';
import 'package:ai39a/view/authentication/login_screen.dart';
import 'package:ai39a/view/authentication/register_screen.dart';
import 'package:ai39a/view/dashboard/dashboard_screen.dart';
import 'package:ai39a/viewmodel/product_view_model.dart';
import 'package:ai39a/viewmodel/user_view_model.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mock_exceptions/mock_exceptions.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  // fake firebase (no internet needed)
  late MockFirebaseAuth mockAuth;
  late FakeFirebaseFirestore fakeFirestore;

  // runs before every test
  setUp(() {
    mockAuth = MockFirebaseAuth(
      mockUser: MockUser(uid: "ram123", email: "ram@gmail.com"),
    );
    fakeFirestore = FakeFirebaseFirestore();

    // fake local storage
    SharedPreferences.setMockInitialValues({});

    // toast is android/ios code, it does not work in test, so we fake it
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          MethodChannel('PonnamKarthik/fluttertoast'),
          (call) async => true,
        );
  });

  // same providers as main.dart, but with fake firebase
  Widget makeTestableWidget(Widget screen) {
    return MultiProvider(
      providers: [
        Provider<UserRepo>(
          create: (_) => UserRepoImpl(firebaseAuth: mockAuth, db: fakeFirestore),
        ),
        ChangeNotifierProvider<UserViewModel>(
          create: (context) =>
              UserViewModel(userRepo: context.read<UserRepo>()),
        ),
        Provider<ProductRepo>(create: (_) => ProductRepoImpl(db: fakeFirestore)),
        ChangeNotifierProvider<ProductViewModel>(
          create: (context) =>
              ProductViewModel(productRepo: context.read<ProductRepo>()),
        ),
      ],
      child: MaterialApp(home: screen),
    );
  }

  group("login screen test", () {
    testWidgets('GIVEN login screen '
        'WHEN screen is opened '
        'THEN email, password and login button are shown', (
      WidgetTester tester,
    ) async {
      // phone size screen (default test screen is too small)
      tester.view.physicalSize = Size(1236, 2745);
      tester.view.devicePixelRatio = 3.0;

      await tester.pumpWidget(makeTestableWidget(LoginScreen()));

      expect(find.text("Sign In"), findsOneWidget);
      expect(find.byKey(Key("loginEmail")), findsOneWidget);
      expect(find.byKey(Key("loginPassword")), findsOneWidget);
      expect(find.byKey(Key("btnLogin")), findsOneWidget);
    });

    testWidgets('GIVEN login screen '
        'WHEN user enters correct email and password and press Log In '
        'THEN dashboard screen is opened', (WidgetTester tester) async {
      tester.view.physicalSize = Size(1236, 2745);
      tester.view.devicePixelRatio = 3.0;

      await tester.pumpWidget(makeTestableWidget(LoginScreen()));

      await tester.enterText(find.byKey(Key("loginEmail")), "ram@gmail.com");
      await tester.enterText(find.byKey(Key("loginPassword")), "password123");
      await tester.tap(find.byKey(Key("btnLogin")));

      // wait until new screen is opened
      await tester.pumpAndSettle();

      expect(find.byType(DashboardScreen), findsOneWidget);

      // userId is saved in shared preferences
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString("userId"), "ram123");
    });

    testWidgets('GIVEN login screen '
        'WHEN user enters wrong password and press Log In '
        'THEN user stays on login screen', (WidgetTester tester) async {
      tester.view.physicalSize = Size(1236, 2745);
      tester.view.devicePixelRatio = 3.0;

      // mock auth accepts any password, so we tell it to throw error
      whenCalling(
        Invocation.method(#signInWithEmailAndPassword, null, {
          #password: "wrongpass",
        }),
      ).on(mockAuth).thenThrow(FirebaseAuthException(code: "wrong-password"));

      await tester.pumpWidget(makeTestableWidget(LoginScreen()));

      await tester.enterText(find.byKey(Key("loginEmail")), "ram@gmail.com");
      await tester.enterText(find.byKey(Key("loginPassword")), "wrongpass");
      await tester.tap(find.byKey(Key("btnLogin")));
      await tester.pumpAndSettle();

      // toast waits 1 second, so we also wait 1 second
      await tester.pump(Duration(seconds: 1));

      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.byType(DashboardScreen), findsNothing);
    });

    testWidgets('GIVEN login screen '
        'WHEN user press Sign up '
        'THEN register screen is opened', (WidgetTester tester) async {
      tester.view.physicalSize = Size(1236, 2745);
      tester.view.devicePixelRatio = 3.0;

      await tester.pumpWidget(makeTestableWidget(LoginScreen()));

      await tester.tap(find.byKey(Key("btnGoToRegister")));
      await tester.pumpAndSettle();

      expect(find.byType(RegisterScreen), findsOneWidget);
    });
  });
}
