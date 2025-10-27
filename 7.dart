import 'dart:io';

// Custom exception untuk input tidak valid
class InvalidCharacterException implements Exception {
  String cause;
  InvalidCharacterException(this.cause);
}

// Custom exception untuk login gagal
class LoginFailedException implements Exception {
  String cause;
  LoginFailedException(this.cause);
}

void main() {
  // Data login yang benar (simulasi)
  const String validUsername = "admin123";
  const String validPassword = "pass123";

  try {
    stdout.write("Masukkan Username: ");
    String? username = stdin.readLineSync();

    stdout.write("Masukkan Password: ");
    String? password = stdin.readLineSync();

    // Cek apakah ada input kosong
    if (username == null ||
        password == null ||
        username.isEmpty ||
        password.isEmpty) {
      throw LoginFailedException(
        "Login Failed, Username/Password tidak boleh kosong",
      );
    }

    // Validasi: hanya huruf dan angka yang boleh
    RegExp validPattern = RegExp(r'^[a-zA-Z0-9]+$');
    if (!validPattern.hasMatch(username) || !validPattern.hasMatch(password)) {
      throw InvalidCharacterException(
        "Login Failed, Username/Password mengandung karakter tidak valid",
      );
    }

    // Cek kecocokan username dan password
    if (username != validUsername || password != validPassword) {
      throw LoginFailedException("Login Failed, Username/Password Salah");
    }

    // Jika semua benar
    print("Login Berhasil! Selamat datang, $username 👋");
  } on InvalidCharacterException catch (e) {
    print(e.cause);
  } on LoginFailedException catch (e) {
    print(e.cause);
  } catch (e) {
    print("Terjadi kesalahan yang tidak terduga: $e");
  }
}
