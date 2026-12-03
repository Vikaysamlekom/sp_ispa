import 'package:flutter_test/flutter_test.dart';
import 'package:sp_ispa/screens/web.dart';

void main() {
  test('menu Beranda web menuju rute / yang memang terdaftar', () {
    expect(ruteMenuWeb('beranda'), '/');
    expect(ruteMenuWeb('konsultasi'), '/konsultasi');
    expect(ruteMenuWeb('tentang'), '/tentang');
    expect(ruteMenuWeb('kontak'), '/tentang');
  });
}
