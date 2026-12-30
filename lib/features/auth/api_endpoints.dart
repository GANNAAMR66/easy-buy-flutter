class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'https://accessories-eshop.runasp.net';

  static const String login = '/api/auth/login';
  static const String register = '/api/auth/register';
  static const String logout = '/api/auth/logout';
  static const String refreshToken = '/api/auth/refresh-token';
  static const String verifyEmail = '/api/auth/verify-email';
  static const String forgotPassword = '/api/auth/forgot-password';
  static const String resetPassword = '/api/auth/reset-password';
  static const String changePassword = '/api/auth/change-password';
  static const String resendOtp = '/api/auth/resend-otp';
  static const String me = '/api/auth/me';
}
