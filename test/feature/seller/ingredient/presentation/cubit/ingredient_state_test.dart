import 'package:dngo/core/services/nhom_nguyen_lieu_service.dart';
import 'package:dngo/feature/seller/ingredient/presentation/cubit/ingredient_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('SellerIngredient parses numeric fields when API returns doubles', () {
    final ingredient = SellerIngredient.fromJson({
      'ma_nguyen_lieu': 'NL001',
      'ten_nguyen_lieu': 'Ca chua',
      'gia_goc': 12000.0,
      'gia_cuoi': 10000.0,
      'don_vi_ban': 'kg',
      'so_luong_ban': 12.0,
      'phan_tram_giam_gia': 15.0,
      'hinh_anh': '/uploads/cachua.png',
      'ngay_cap_nhat': '2026-04-23T10:00:00.000Z',
    });

    expect(ingredient.price, 12000);
    expect(ingredient.finalPrice, 10000);
    expect(ingredient.availableQuantity, 12);
    expect(ingredient.discountPercent, 15);
  });

  test(
    'SellerProductsMeta parses pagination fields when API returns doubles',
    () {
      final meta = SellerProductsMeta.fromJson({
        'page': 1.0,
        'limit': 12.0,
        'total': 24.0,
        'hasNext': true,
      });

      expect(meta.page, 1);
      expect(meta.limit, 12);
      expect(meta.total, 24);
      expect(meta.hasNext, isTrue);
    },
  );
}
