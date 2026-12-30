# Login & Register Testing

## Why fake Firebase?

The calculator had no internet. Login and register use **Firebase**. In a test we don't want real
Firebase (needs internet, creates real accounts, 2nd run fails with "email already in use").

So we use two fake packages (already in `dev_dependencies`):

- `MockFirebaseAuth` → fake login / register
- `FakeFirebaseFirestore` → fake database

We pass them to our repository:

```dart
UserRepoImpl(firebaseAuth: mockAuth, db: fakeFirestore)
```

In the app (`main.dart`) we still write `UserRepoImpl()`, which uses the real Firebase.

## New things in these tests

| Code | Meaning |
|------|---------|
| `setUp(() { ... })` | Runs before every test, so every test starts fresh |
| `makeTestableWidget(LoginScreen())` | Puts the screen inside `MultiProvider` + `MaterialApp`, same as `main.dart` |
| `MockUser(uid: "ram123", email: "ram@gmail.com")` | The user that is logged in after login |
| `whenCalling(...).on(mockAuth).thenThrow(...)` | `MockFirebaseAuth` accepts **any** password. This line makes it throw an error, e.g. for a wrong password |
| `pumpAndSettle()` | Wait until the new screen is fully open |
| `pump(Duration(seconds: 1))` | Toast waits 1 second, so the test also waits 1 second |
| `tester.view.physicalSize = ...` | Makes the test screen phone size. The default test screen is too small for the login screen |
| `setMockMethodCallHandler(... fluttertoast ...)` | Toast is Android/iOS code, so we fake it in the test |
| `SharedPreferences.setMockInitialValues({})` | Fake local storage (login saves `userId`) |

## Keys added to screens

- **Login:** `loginEmail`, `loginPassword`, `btnLogin`, `btnGoToRegister`
- **Register:** `registerEmail`, `registerPassword`, `registerName`, `registerAddress`,
  `registerContact`, `btnRegister`

## Test cases

| ID | Screen | GIVEN | WHEN | THEN |
|----|--------|-------|------|------|
| TC-01 | Login | Login screen | Screen is opened | Email, password and login button are shown |
| TC-02 | Login | Login screen | Enter `ram@gmail.com` / `password123`, press Log In | Dashboard opens, `userId` = `ram123` is saved |
| TC-03 | Login | Login screen | Enter wrong password `wrongpass`, press Log In | Stays on login screen |
| TC-04 | Login | Login screen | Press Sign up | Register screen opens |
| TC-05 | Register | Register screen | Screen is opened | All 5 fields and Register button are shown |
| TC-06 | Register | Register screen opened from login | Fill all fields, press Register | User is saved in Firestore, back on login screen |
| TC-07 | Register | Register screen | Register with existing email `ram@gmail.com` | Stays on register screen |
| TC-08 | Integration | Login screen | Register a new account, then log in with it | Dashboard is shown |

## How to run

```bash
flutter test test/login_widget_test.dart
flutter test test/register_widget_test.dart

# start an emulator first
flutter test integration_test/login_register_integration_test.dart
```

## Practice for students

1. Write a test: login with `hari@gmail.com` (user not found) stays on the login screen.
2. Write a test: after a successful register, `mockAuth.currentUser!.email` is `sita@gmail.com`.
3. Add validation (empty email shows "Email is required") and write a test for it.

---

# Dashboard Testing

File: `test/dashboard_widget_test.dart`

Dashboard does not use login, so we only need **fake Firestore** (for products).
`makeTestableWidget` gives `ProductViewModel` and `ImageViewModel`, because
HomeScreen loads products and the + button opens AddProductScreen.

## New things

| Code | Meaning |
|------|---------|
| `fakeFirestore.collection("product").doc("p1").set({...})` | Put a product in the fake database **before** opening the screen |
| `find.text("Profile")` + `tap` | Tap a bottom navigation item by its label (no Key needed) |
| `find.byType(FloatingActionButton)` | Find the + button by its widget type |
| `pump(Duration(seconds: 1))` instead of `pumpAndSettle()` | Product image (`CachedNetworkImage`) shows a loading spinner forever in a test because there is no internet. `pumpAndSettle()` waits for animations to stop, so it never finishes. `pump()` just waits a fixed time |

## Test cases

| ID | GIVEN | WHEN | THEN |
|----|-------|------|------|
| TC-D01 | Dashboard screen | Screen is opened | Home, Search, Notifications, Profile are shown, HomeScreen is shown |
| TC-D02 | Dashboard screen | Press Profile | ProfileScreen ("Softwarica") is shown |
| TC-D03 | Dashboard screen | Press Search | Search page is shown, HomeScreen is not |
| TC-D04 | Apple and Banana saved in Firestore | Dashboard is opened | "Apple", "Banana" and "Fresh apple" are shown |
| TC-D05 | Dashboard screen | Press + button | AddProductScreen opens |

```bash
flutter test test/dashboard_widget_test.dart
```

## Practice for students

1. Press Notifications and check that `"2"` is shown.
2. Press Profile, then Home, and check that HomeScreen is shown again.
3. Save 3 products in Firestore and check that `find.byType(ProductCard)` finds 3 widgets.
