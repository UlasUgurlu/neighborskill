import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:neighborskill/models/user_model.dart';

class AuthService with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  User? get currentUser => _auth.currentUser;
  bool get isLoggedIn => currentUser != null;
  
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Mevcut kullanıcıyı UserModel olarak getir
  Future<UserModel?> getCurrentUserModel() async {
    if (currentUser == null) return null;
    
    try {
      DocumentSnapshot userDoc = await _firestore
          .collection('users')
          .doc(currentUser!.uid)
          .get();
      
      if (userDoc.exists) {
        return UserModel.fromFirestore(userDoc);
      }
      return null;
    } catch (e) {
      debugPrint('Kullanıcı bilgilerini alırken hata: $e');
      return null;
    }
  }
  
  // Email ve şifre ile kayıt
  Future<UserCredential> registerWithEmail(
    String email, 
    String password,
    String displayName,
    String phone,
  ) async {
    try {
      UserCredential credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      // Kullanıcı profilini güncelle
      await credential.user?.updateDisplayName(displayName);
      
      // Firestore'a kullanıcı bilgilerini kaydet
      await _createUserInFirestore(
        credential.user!.uid,
        email,
        displayName,
        phone,
      );
      
      return credential;
    } catch (e) {
      rethrow;
    }
  }
  
  // Kullanıcı bilgilerini Firestore'a kaydet
  Future<void> _createUserInFirestore(
    String uid,
    String email,
    String displayName,
    String phone,
  ) async {
    // Varsayılan kullanıcı modeli
    UserModel newUser = UserModel(
      uid: uid,
      email: email,
      phone: phone,
      displayName: displayName,
      photoURL: null,
      location: UserLocation(
        neighborhood: '',
        district: '',
        coordinates: const GeoPoint(0, 0),
      ),
      skills: [],
      needs: [],
      availability: [],
      rating: 0.0,
      reviewCount: 0,
      isPremium: false,
      createdAt: DateTime.now(),
      isVerified: false,
    );
    
    // Firestore'a kaydet
    await _firestore
        .collection('users')
        .doc(uid)
        .set(newUser.toMap());
  }
  
  // Email ve şifre ile giriş
  Future<UserCredential> loginWithEmail(String email, String password) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      rethrow;
    }
  }
  
  // Telefonla kimlik doğrulama - doğrulama kodu gönderme
  Future<String> verifyPhone(String phoneNumber) async {
    String verificationId = '';
    
    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          await _auth.signInWithCredential(credential);
        },
        verificationFailed: (FirebaseAuthException e) {
          throw e;
        },
        codeSent: (String vId, int? resendToken) {
          verificationId = vId;
        },
        codeAutoRetrievalTimeout: (String vId) {
          verificationId = vId;
        },
      );
      
      return verificationId;
    } catch (e) {
      rethrow;
    }
  }
  
  // SMS kodu ile telefon doğrulama
  Future<UserCredential> verifyOTP(
    String verificationId, 
    String smsCode
  ) async {
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: smsCode,
      );
      
      return await _auth.signInWithCredential(credential);
    } catch (e) {
      rethrow;
    }
  }
  
  // Çıkış yap
  Future<void> logout() async {
    try {
      await _auth.signOut();
      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }
  
  // Şifre sıfırlama maili gönder
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } catch (e) {
      rethrow;
    }
  }
  
  // Kullanıcı profilini güncelle
  Future<void> updateUserProfile(UserModel updatedUser) async {
    try {
      await _firestore
          .collection('users')
          .doc(currentUser!.uid)
          .update(updatedUser.toMap());
      
      // Profil fotoğrafı ve displayName gibi temel Firebase Auth bilgilerini güncelle
      if (updatedUser.displayName != currentUser!.displayName) {
        await currentUser!.updateDisplayName(updatedUser.displayName);
      }
      
      if (updatedUser.photoURL != currentUser!.photoURL) {
        await currentUser!.updatePhotoURL(updatedUser.photoURL);
      }
      
      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }
  
  // Telefon numarası doğrulanmış olarak işaretle
  Future<void> markPhoneAsVerified() async {
    try {
      await _firestore
          .collection('users')
          .doc(currentUser!.uid)
          .update({'isVerified': true});
      
      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }
}