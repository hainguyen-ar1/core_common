// import 'package:amazon_cognito_identity_dart_2/cognito.dart';

// class AuthCognito {
//   String cognitoUserPoolId;
//   String cognitoClientId;
//   String clientSecret;
//   String cognitoIdentityPoolId;
//   late CognitoUserPool _userPool;
//   late CognitoUser _cognitoUser;

//   AuthCognito(this.cognitoUserPoolId, this.cognitoClientId, this.clientSecret,
//       this.cognitoIdentityPoolId) {
//     _userPool = CognitoUserPool(cognitoUserPoolId, cognitoClientId,
//         clientSecret: clientSecret);
//   }

//   Future<CognitoUserPoolData> signUp(String username, String password) async {
//     var userData = await _userPool.signUp(username, password);
//     _cognitoUser = userData.user;
//     return userData;
//   }

//   Future<CognitoUserSession?> signIn(String username, String password) async {
//     _cognitoUser = CognitoUser(username, _userPool, clientSecret: clientSecret);
//     final authDetails = AuthenticationDetails(
//       username: username,
//       password: password,
//     );
//     final session = await _cognitoUser.authenticateUser(authDetails);
//     return session;
//   }

//   Future resendCode() async {
//     return _cognitoUser.resendConfirmationCode();
//   }

//   Future<bool> confirmSignUp(String code,
//       [bool forceAliasCreation = false]) async {
//     return _cognitoUser.confirmRegistration(code, forceAliasCreation);
//   }

//   Future<void> signOut() async {
//     return _cognitoUser.signOut();
//   }
// }
