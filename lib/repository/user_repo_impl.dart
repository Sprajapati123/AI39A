import 'package:ai39a/model/user_model.dart';
import 'package:ai39a/repository/user_repo.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserRepoImpl implements UserRepo {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  @override
  Future<void> addUser(String id, UserModel model) async {
    return await firestore
        .collection("user")
        .doc(id).set(model.toMap());
  }

  @override
  Future<void> deleteUser(String id) async{
    return await firestore
        .collection("user")
        .doc(id).delete();
  }

  @override
  Future<void> editProfile(String id, UserModel model) async{
    return await firestore
        .collection("user")
        .doc(id).update(model.toMap());
  }

  @override
  Future<void> forgetPassword(String email) async {
    return await auth.sendPasswordResetEmail(email: email);
  }

  @override
  Future<void> logout() async {
    return await auth.signOut();
  }

  @override
  Future<List<UserModel>> getAllUser() {
    // TODO: implement getAllUser
    throw UnimplementedError();
  }

  @override
  Future<UserModel> getUserById(String id) {
    // TODO: implement getUserById
    throw UnimplementedError();
  }

  @override
  Future<String> login(String email, String password) async {
    final user = await auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    final userId = user.user?.uid;
    if (userId == null) {
      throw Exception("Invalid login");
    }
    return userId;
  }

  @override
  Future<String> register(String email, String password) async {
    final user = await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final userId = user.user?.uid;
    if (userId == null) {
      throw Exception("unable to register");
    }
    return userId;
  }
}
