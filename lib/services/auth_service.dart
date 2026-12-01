class AuthUser {
  final String fullName;
  final String username;
  final String password;

  const AuthUser({
    required this.fullName,
    required this.username,
    required this.password,
  });
}

class AuthService {
  AuthService._internal();
  static final AuthService instance = AuthService._internal();

  final List<AuthUser> _users = [
    const AuthUser(
      fullName: 'Penjelajah Bandung',
      username: 'nongkrong',
      password: '123456',
    ),
  ];

  AuthUser? _currentUser;

  AuthUser? get currentUser => _currentUser;

  String? login({
    required String username,
    required String password,
  }) {
    final cleanUsername = username.trim().toLowerCase();
    final cleanPassword = password;

    if (cleanUsername.isEmpty) {
      return 'Username wajib diisi.';
    }
    if (cleanPassword.isEmpty) {
      return 'Password wajib diisi.';
    }

    for (final user in _users) {
      if (user.username.toLowerCase() == cleanUsername &&
          user.password == cleanPassword) {
        _currentUser = user;
        return null;
      }
    }

    return 'Username atau password tidak sesuai.';
  }

  String? register({
    required String fullName,
    required String username,
    required String password,
    required String confirmPassword,
  }) {
    final cleanName = fullName.trim();
    final cleanUsername = username.trim().toLowerCase();

    if (cleanName.isEmpty) {
      return 'Nama lengkap wajib diisi.';
    }
    if (cleanUsername.isEmpty) {
      return 'Username wajib diisi.';
    }
    if (cleanUsername.contains(' ')) {
      return 'Username tidak boleh mengandung spasi.';
    }
    if (cleanUsername.length < 3) {
      return 'Username minimal 3 karakter.';
    }
    if (password.length < 4) {
      return 'Password minimal 4 karakter.';
    }
    if (password != confirmPassword) {
      return 'Konfirmasi password tidak cocok.';
    }

    final exists = _users.any(
      (user) => user.username.toLowerCase() == cleanUsername,
    );
    if (exists) {
      return 'Username sudah terdaftar, silakan pakai yang lain.';
    }

    final newUser = AuthUser(
      fullName: cleanName,
      username: cleanUsername,
      password: password,
    );
    _users.add(newUser);
    _currentUser = newUser;
    return null;
  }

  void logout() {
    _currentUser = null;
  }
}