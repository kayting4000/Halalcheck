import 'package:firebase_auth/firebase_auth.dart';

String authErrorMessage(Object error) {
  if (error is FirebaseAuthException) {
    final details = error.message?.toLowerCase() ?? '';
    if (error.code == 'permission-denied-on-the-service' ||
        error.code == 'permission-denied-on-the-service.' ||
        error.code == 'permission-denied' ||
        details.contains('permission denied on the service')) {
      return 'Firebase denied the Android sign-in request. Confirm Email/Password is enabled in Firebase Authentication. Check the Firebase API key restrictions in Google Cloud: allow the Identity Toolkit and Secure Token APIs, and register this Android app package with the signing certificate SHA-1.';
    }

    switch (error.code) {
      case 'email-already-in-use':
        return 'This email is already registered. Sign in or use a different email.';
      case 'user-not-found':
        return 'No account exists for this email. Create an account first.';
      case 'wrong-password':
      case 'invalid-credential':
        return 'The email or password is incorrect.';
      case 'user-disabled':
        return 'This account has been disabled. Contact support for help.';
      case 'invalid-email':
      case 'missing-email':
        return 'Enter a valid email address.';
      case 'weak-password':
        return 'Choose a stronger password with at least 6 characters.';
      case 'missing-password':
        return 'Enter a password.';
      case 'operation-not-allowed':
      case 'admin-restricted-operation':
        return 'Email/password sign-up is disabled. Enable it in Firebase Console under Authentication > Sign-in method.';
      case 'network-request-failed':
        return 'Could not reach Firebase. Check your internet connection and try again.';
      case 'too-many-requests':
        return 'Firebase temporarily blocked requests. Wait a while before trying again.';
      case 'invalid-api-key':
      case 'configuration-not-found':
        return 'Firebase rejected this app configuration. Check that the Firebase options match this platform.';
      case 'app-not-authorized':
      case 'unauthorized-domain':
        return 'This app or website is not authorized for Firebase Authentication. Check Firebase Console > Authentication > Settings > Authorized domains.';
      case 'web-storage-unsupported':
        return 'Your browser is blocking the storage Firebase needs. Enable site storage and try again.';
      case 'captcha-check-failed':
        return 'Firebase could not verify this browser request. Check browser privacy settings and try again.';
      default:
        final details = error.message?.trim();
        if (details == null || details.isEmpty) {
          return 'Firebase Authentication failed (${error.code}).';
        }
        return 'Firebase Authentication failed (${error.code}): $details';
    }
  }

  if (error is FirebaseException) {
    final details = error.message?.trim();
    final suffix = details == null || details.isEmpty ? '' : ': $details';
    return 'Firebase error (${error.plugin}/${error.code})$suffix';
  }

  return 'Could not complete the request: $error';
}
