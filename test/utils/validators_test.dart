import 'package:flutter_test/flutter_test.dart';
import 'package:rpl_keamanan/utils/validators.dart';

void main() {
  group('isValidEmail', () {
    test('menerima email valid', () {
      expect(Validators.isValidEmail('user@example.com'), isTrue);
      expect(Validators.isValidEmail('a.b@mail.co.id'), isTrue);
    });
    test('menolak email tidak valid', () {
      expect(Validators.isValidEmail('userexample.com'), isFalse);
      expect(Validators.isValidEmail('user@example'), isFalse);
      expect(Validators.isValidEmail('@example.com'), isFalse);
      expect(Validators.isValidEmail('a@@example.com'), isFalse);
      expect(Validators.isValidEmail(''), isFalse);
    });
  });

  group('sanitize', () {
    test('mengganti karakter berbahaya', () {
      expect(
        Validators.sanitize('<script>alert("x")</script>'),
        '&lt;script&gt;alert(&quot;x&quot;)&lt;/script&gt;',
      );
      expect(Validators.sanitize("O'Brien"), 'O&#39;Brien');
      expect(Validators.sanitize('Tom & Jerry'), 'Tom &amp; Jerry');
    });
    test('menghapus spasi di tepi dan membiarkan teks aman', () {
      expect(Validators.sanitize('  halo  '), 'halo');
      expect(Validators.sanitize('Budi Santoso'), 'Budi Santoso');
    });
  });

  group('validateText', () {
    test('menolak null dan teks kosong', () {
      expect(Validators.validateText(null), 'Field tidak boleh kosong');
      expect(Validators.validateText('   '), 'Field tidak boleh kosong');
    });
    test('memeriksa panjang', () {
      expect(Validators.validateText('abc'), isNull);
      expect(Validators.validateText('a' * 101),
          'Field harus antara 1-100 karakter');
      expect(
        Validators.validateText('ab', fieldName: 'Nama', minLength: 3),
        'Nama harus antara 3-100 karakter',
      );
    });
  });

  group('validasi tambahan', () {
    test('validatePhone', () {
      expect(Validators.validatePhone('081234567890'), isNull);
      expect(Validators.validatePhone('12345'), isNotNull);
      expect(Validators.validatePhone('08123abc4567'), isNotNull);
      expect(Validators.validatePhone('12345678901234'), isNotNull);
    });
    test('validateUrl', () {
      expect(Validators.validateUrl('https://amikom.ac.id'), isNull);
      expect(Validators.validateUrl('http://localhost:8080'), isNull);
      expect(Validators.validateUrl('ftp://contoh.com'), isNotNull);
      expect(Validators.validateUrl('amikom.ac.id'), isNotNull);
    });
    test('validatePassword', () {
      expect(Validators.validatePassword('Abcdef1!'), isNull);
      expect(Validators.validatePassword('Abc1!'), isNotNull);
      expect(Validators.validatePassword('abcdefg1!'), isNotNull);
      expect(Validators.validatePassword('Abcdefgh!'), isNotNull);
      expect(Validators.validatePassword('Abcdefg1'), isNotNull);
    });
  });
}
