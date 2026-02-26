class LoginResponseDto {
  final bool ok;
  final String? accessToken;
  final String? message;

  LoginResponseDto({required this.ok, this.accessToken, this.message});

  factory LoginResponseDto.fromJson(Map<String, dynamic> json) {
    return LoginResponseDto(
      ok: json['ok'] == true,
      accessToken: json['access_token'] as String?,
      message: json['message'] as String?,
    );
  }
}

class BasicResponseDto {
  final bool ok;
  final String? message;

  BasicResponseDto({required this.ok, this.message});

  factory BasicResponseDto.fromJson(Map<String, dynamic> json) {
    return BasicResponseDto(
      ok: json['ok'] == true,
      message: json['message'] as String?,
    );
  }
}