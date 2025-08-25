class LoginResponse {
  String? accessToken;
  String? idToken;
  String? finosCode;
  String? refreshToken;

  LoginResponse({
    this.accessToken,
    this.idToken,
    this.finosCode,
    this.refreshToken,
  });

  Map<String, dynamic> toJson() => {
        "access_token": accessToken,
        "id_token": idToken,
        "finos_code": finosCode,
        "refresh_token": refreshToken,
      };

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
        accessToken: json["access_token"],
        idToken: json["id_token"],
        finosCode: json["finos_code"],
        refreshToken: json["refresh_token"],
      );
}
