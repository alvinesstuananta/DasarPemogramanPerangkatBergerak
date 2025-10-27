import 'dart:io';

class EmptyInputException implements Exception {
  String cause;
  EmptyInputException(this.cause);
}

class InvalidFormatException implements Exception {
  String cause;
  InvalidFormatException(this.cause);
}

class InvalidNumberException implements Exception {
  String cause;
  InvalidNumberException(this.cause);
}

void main() {
  print("===Program Manajemen Data Film===");

  try {
    stdout.write("Masukan judul film:");
    String? judul = stdin.readLineSync();
    if (judul == null || judul.trim().isEmpty) {
      throw EmptyInputException("Judul film tidak boleh kosong!");
    }
    //tahun rilis
    stdout.write("Masukan tahun rilis:");
    String? tahunInput = stdin.readLineSync();
    if (tahunInput == null || tahunInput.trim().isEmpty) {
      throw EmptyInputException("Tahun rilis tidak boleh kosong!");
    }
    int tahun = int.parse(tahunInput);
    if (tahun <= 0) {
      throw InvalidNumberException("Tahun rilis tidak boleh nol atau negatif");
    }

    //durasi film
    stdout.write("Masukan durasi film(menit): ");
    String? durasiInput = stdin.readLineSync();
    if (durasiInput == null || durasiInput.trim().isEmpty) {
      throw EmptyInputException("Durasi film tidak boleh kosong!");
    }
    int durasi = int.parse(durasiInput);
    if (durasi <= 0) {
      throw InvalidNumberException("Durasi film harus lebih dari 0 menit!");
    }

    //jika input valid
    print("\n=== Data Film Berhasil Disimpan ===");
    print("Judul: $judul");
    print("Tahun Rilis: $tahun");
    print("Durasi: $durasi menit");
  } on EmptyInputException catch (e) {
    print("❌ Error: ${e.cause}");
  } on FormatException catch (e) {
    print(
      "❌ Error: Format input tidak valid! Pastikan memasukan angka untuk tahun dan durasi.",
    );
  } on InvalidNumberException catch (e) {
    print("❌ Error: ${e.cause}");
  } catch (e) {
    print("❌Terjadi error yang tidak di ketahui: $e");
  } finally {
    print("\n✅ Program selesai di jalankan.");
  }
}
