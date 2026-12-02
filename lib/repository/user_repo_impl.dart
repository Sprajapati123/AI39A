import 'package:ai39a/model/user_model.dart';
import 'package:ai39a/repository/user_repo.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserRepoImpl implements UserRepo {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  @override
  addUser() {
    // TODO: implement addUser
    throw UnimplementedError();
  }

  @override
  Future<void> deleteUser(String id) {
    // TODO: implement deleteUser
    throw UnimplementedError();
  }

  @override
  Future<void> editProfile(String id, UserModel model) {
    // TODO: implement editProfile
    throw UnimplementedError();
  }

  @override
  Future<void> forgetPassword(String email) {
    // TODO: implement forgetPassword
    throw UnimplementedError();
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
    if(userId == null){
      throw Exception("Invalid login");
    }
    return userId;
  }

  @override
  Future<void> logout() {
    // TODO: implement logout
    throw UnimplementedError();
  }

  @override
  Future<String> register(String email, String password) async {
    final user = await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final userId = user.user?.uid;
    if(userId == null){
      throw Exception("unable to register");
    }
    return userId;
  }
}
