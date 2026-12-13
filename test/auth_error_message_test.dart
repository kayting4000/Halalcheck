import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halal_scanner/services/auth_error_message.dart';

void main() {
  group('authErrorMessage', () {
    test('explains when email/password sign-up is disabled', () {
      final message = authErrorMessage(
        FirebaseAuthException(code: 'operation-not-allowed'),
      );

      expect(message, contains('Enable it in Firebase Console'));
    });

    test('explains Firebase service permission denials', () {
      final message = authErrorMessage(
        FirebaseAuthException(code: 'permission-denied-on-the-service.'),
      );

      expect(message, contains('Identity Toolkit API'));
      expect(message, contains('Secure Token APIs'));
      expect(message, contains('signing certificate SHA-1'));
    });

    test('recognizes Android service denials returned with an unknown code',
        () {
      final message = authErrorMessage(
        FirebaseAuthException(
          code: 'unknown',
          message:
              'An internal error has occurred. [ Permission denied on the service. ]',
        ),
      );

      expect(message, contains('Firebase API key restrictions'));
      expect(message, contains('signing certificate SHA-1'));
    });

    test('includes unknown Firebase Auth error codes for diagnosis', () {
      final message = authErrorMessage(
        FirebaseAuthException(
          code: 'some-new-auth-error',
          message: 'Unexpected response',
        ),
      );

      expect(message, contains('some-new-auth-error'));
      expect(message, contains('Unexpected response'));
    });

    test('shows Firebase plugin and code for non-auth errors', () {
      final message = authErrorMessage(
        FirebaseException(
          plugin: 'cloud_firestore',
          code: 'permission-denied',
        ),
      );

      expect(message, contains('cloud_firestore/permission-denied'));
    });
  });
}
