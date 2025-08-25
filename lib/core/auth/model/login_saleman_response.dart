class Token {
  String? accessToken;
  int? expiresIn;
  int? refreshExpiresIn;
  String? refreshToken;
  String? tokenType;
  String? idToken;
  int? notBeforePolicy;
  String? sessionState;
  String? scope;
  String? identityId;
  String? clientId;
  String? clientSecret;

  Token({
    this.accessToken,
    this.expiresIn,
    this.refreshExpiresIn,
    this.refreshToken,
    this.tokenType,
    this.idToken,
    this.notBeforePolicy,
    this.sessionState,
    this.scope,
    this.identityId,
    this.clientId,
    this.clientSecret,
  });

  factory Token.fromJson(Map<String, dynamic> json) => Token(
        accessToken: json['access_token'] as String?,
        expiresIn: json['expires_in'] as int?,
        refreshExpiresIn: json['refresh_expires_in'] as int?,
        refreshToken: json['refresh_token'] as String?,
        tokenType: json['token_type'] as String?,
        idToken: json['id_token'] as String?,
        notBeforePolicy: json['not-before-policy'] as int?,
        sessionState: json['session_state'] as String?,
        scope: json['scope'] as String?,
        identityId: json['identityId'] as String?,
        clientId: json['client_id'] as String?,
        clientSecret: json['client_secret'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'access_token': accessToken,
        'expires_in': expiresIn,
        'refresh_expires_in': refreshExpiresIn,
        'refresh_token': refreshToken,
        'token_type': tokenType,
        'id_token': idToken,
        'not-before-policy': notBeforePolicy,
        'session_state': sessionState,
        'scope': scope,
        'identityId': identityId,
        'client_id': clientId,
        'client_secret': clientSecret,
      };
}

class Data {
  Token? token;

  Data({this.token});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        token: json['token'] == null
            ? null
            : Token.fromJson(json['token'] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'token': token?.toJson(),
      };
}

class Message {
  String? code;
  String? message;

  Message({this.code, this.message});

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        code: json['code'] as String?,
        message: json['message'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'code': code,
        'message': message,
      };
}

class LoginSaleManResponse {
  List<Message>? messages;
  Data? data;

  LoginSaleManResponse({this.messages, this.data});

  factory LoginSaleManResponse.fromJson(Map<String, dynamic> json) {
    return LoginSaleManResponse(
      messages: (json['messages'] as List<dynamic>?)
          ?.map((e) => Message.fromJson(e as Map<String, dynamic>))
          .toList(),
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() => {
        'messages': messages?.map((e) => e.toJson()).toList(),
        'data': data?.toJson(),
      };
}


class GetSaleManResponse {
  List<Message>? messages;
  Token? data;

  GetSaleManResponse({this.messages, this.data});

  factory GetSaleManResponse.fromJson(Map<String, dynamic> json) {
    return GetSaleManResponse(
      messages: (json['messages'] as List<dynamic>?)
          ?.map((e) => Message.fromJson(e as Map<String, dynamic>))
          .toList(),
      data: json['data'] == null
          ? null
          : Token.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() => {
        'messages': messages?.map((e) => e.toJson()).toList(),
        'data': data?.toJson(),
      };
}
