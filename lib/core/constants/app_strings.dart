class AppStrings {
  AppStrings._();

  // App
  static const String appName = 'Clean Architecture Sample';
  static const String appTagline = 'Smart Document Tools';

  // Login
  static const String login = 'Login';
  static const String welcomeBack = 'Welcome Back!';
  static const String loginSubtitle = 'Sign in to continue to your account';
  static const String email = 'Email Address';
  static const String emailHint = 'Enter your email';
  static const String password = 'Password';
  static const String passwordHint = 'Enter your password';
  static const String forgotPassword = 'Forgot Password?';
  static const String signIn = 'Sign In';
  static const String loggingIn = 'Signing In...';

  // Validation
  static const String emailRequired = 'Email is required';
  static const String emailInvalid = 'Please enter a valid email';
  static const String passwordRequired = 'Password is required';
  static const String passwordShort = 'Password must be at least 2 characters';

  // Home
  static const String home = 'Home';
  static const String promptTypes = 'Prompt Types';
  static const String hello = 'Hello';
  static const String selectPromptType = 'Select a prompt type to get started';
  static const String noPrompts = 'No prompt types available';
  static const String tryAgain = 'Try Again';
  static const String logout = 'Logout';
  static const String logoutConfirm = 'Are you sure you want to logout?';
  static const String cancel = 'Cancel';

  // Errors
  static const String serverError = 'Server error occurred. Please try again.';
  static const String networkError = 'No internet connection. Please check your network.';
  static const String unknownError = 'An unknown error occurred.';
  static const String sessionExpired = 'Your session has expired. Please login again.';
  static const String invalidCredentials = 'These credentials do not match our records.';

  // API
  static const String baseUrl = 'https://demo.com/api';
  static const String loginEndpoint = '/login';
  static const String promptsEndpoint = '/prompts';
}
