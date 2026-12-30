import 'package:ai39a/repository/user_repo.dart';
import 'package:ai39a/repository/user_repo_impl.dart';
import 'package:ai39a/view/authentication/login_screen.dart';
import 'package:ai39a/view/authentication/register_screen.dart';
import 'package:ai39a/viewmodel/user_view_model.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mock_exceptions/mock_exceptions.dart';
import 'package:provider/provider.dart';

void main() {
  // fake firebase (no internet needed)
  late MockFirebaseAuth mockAuth;
  late FakeFirebaseFirestore fakeFirestore;

  // runs before every test
  setUp(() {
    mockAuth = MockFirebaseAuth();
    fakeFirestore = FakeFirebaseFirestore();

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
      ],
      child: MaterialApp(home: screen),
    );
  }

  group("register screen test", () {
    testWidgets('GIVEN register screen '
        'WHEN screen is opened '
        'THEN all fields and register button are shown', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(makeTestableWidget(RegisterScreen()));

      expect(find.byKey(Key("registerEmail")), findsOneWidget);
      expect(find.byKey(Key("registerPassword")), findsOneWidget);
      expect(find.byKey(Key("registerName")), findsOneWidget);
      expect(find.byKey(Key("registerAddress")), findsOneWidget);
      expect(find.byKey(Key("registerContact")), findsOneWidget);
      expect(find.byKey(Key("btnRegister")), findsOneWidget);
    });

    testWidgets('GIVEN register screen '
        'WHEN user fills all fields and press Register '
        'THEN user is saved in firestore and login screen is shown', (
      WidgetTester tester,
    ) async {
      // phone size screen (default test screen is too small for login screen)
      tester.view.physicalSize = Size(1236, 2745);
      tester.view.devicePixelRatio = 3.0;

      // start from login screen and go to register, like a real user
      await tester.pumpWidget(makeTestableWidget(LoginScreen()));
      await tester.tap(find.byKey(Key("btnGoToRegister")));
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(Key("registerEmail")), "sita@gmail.com");
      await tester.enterText(find.byKey(Key("registerPassword")), "sita12345");
      await tester.enterText(find.byKey(Key("registerName")), "Sita");
      await tester.enterText(find.byKey(Key("registerAddress")), "Kathmandu");
      await tester.enterText(find.byKey(Key("registerContact")), "9800000000");
      await tester.tap(find.byKey(Key("btnRegister")));
      await tester.pumpAndSettle();

      // user is saved in fake firestore
      final uid = mockAuth.currentUser!.uid;
      final user = await fakeFirestore.collection("user").doc(uid).get();
      expect(user["name"], "Sita");
      expect(user["email"], "sita@gmail.com");
      expect(user["address"], "Kathmandu");
      expect(user["contact"], "9800000000");

      // register screen is closed, login screen is shown again
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.byType(RegisterScreen), findsNothing);
    });

    testWidgets('GIVEN register screen '
        'WHEN user registers with an email that already exists '
        'THEN user stays on register screen', (WidgetTester tester) async {
      // mock auth does not remember users, so we tell it to throw error
      whenCalling(
        Invocation.method(#createUserWithEmailAndPassword, null, {
          #email: "ram@gmail.com",
        }),
      ).on(mockAuth).thenThrow(
        FirebaseAuthException(code: "email-already-in-use"),
      );

      await tester.pumpWidget(makeTestableWidget(RegisterScreen()));

      await tester.enterText(find.byKey(Key("registerEmail")), "ram@gmail.com");
      await tester.enterText(find.byKey(Key("registerPassword")), "ram12345");
      await tester.tap(find.byKey(Key("btnRegister")));
      await tester.pumpAndSettle();

      // toast waits 1 second, so we also wait 1 second
      await tester.pump(Duration(seconds: 1));

      expect(find.byType(RegisterScreen), findsOneWidget);
    });
  });
}
