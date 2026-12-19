import 'package:flutter_test/flutter_test.dart';

import 'package:ah_developer_kiryana_store/models/product.dart';
import 'package:ah_developer_kiryana_store/utils/bulk_rate_planner.dart';
import 'package:ah_developer_kiryana_store/utils/rate_list_export.dart';
import 'package:ah_developer_kiryana_store/utils/rate_margin.dart';

Product _p(String b, {double cost = 0, double cash = 0, double shopkeeper = 0, String cat = 'A'}) =>
    Product(barcode: b, name: b, category: cat, cost: cost, salePrice: cash, shopkeeperPrice: shopkeeper);

void main() {
  group('isBelowCost', () {
    test('rate cost se kam', () => expect(isBelowCost(90, 100), isTrue));
    test('rate cost ke barabar/zyada', () {
      expect(isBelowCost(100, 100), isFalse);
      expect(isBelowCost(120, 100), isFalse);
    });
    test('cost ya rate 0 => warning nahi', () {
      expect(isBelowCost(50, 0), isFalse);
      expect(isBelowCost(0, 100), isFalse);
    });
  });

  group('fasal udhaar rate = nakad + barhotri', () {
    test('%, Rs, category filter, rupay tak gol', () {
      var plan = planShopkeeperRates(products: [_p('a', cash: 4433)], rule: BulkRateRule.percentOff, value: 10);
      expect(plan.rows.single.newRate, 4876); // 4876.3
      expect(plan.rows.single.baseRate, 4433);
      plan = planShopkeeperRates(
          products: [_p('x', cash: 100), _p('y', cash: 200, cat: 'B')], rule: BulkRateRule.amountOff, value: 10, category: 'B');
      expect(plan.rows.map((r) => (r.product.barcode, r.newRate)), [('y', 210)]);
    });

    test('nakad 0 skip, pehle se set skip, onlyUnset off to overwrite, cost se kam ki warning', () {
      final products = [_p('a'), _p('b', cash: 100, shopkeeper: 120), _p('c', cash: 100, cost: 150)];
      final plan = planShopkeeperRates(products: products, rule: BulkRateRule.percentOff, value: 5);
      expect(plan.rows.map((r) => r.product.barcode), ['c']);
      expect([plan.skippedNoBase, plan.skippedAlreadySet, plan.belowCostCount], [1, 1, 1]);
      final all = planShopkeeperRates(products: products, rule: BulkRateRule.percentOff, value: 5, onlyUnset: false);
      expect(all.rows.map((r) => r.oldRate), [120, 0]);
    });

    test('ghalat value => khali plan', () {
      expect(planShopkeeperRates(products: [_p('a', cash: 100)], rule: BulkRateRule.percentOff, value: 0).rows, isEmpty);
      expect(planShopkeeperRates(products: [_p('a', cash: 100)], rule: BulkRateRule.percentOff, value: 0.1).rows, isEmpty);
    });
  });

  test('rate list export mein Shopkeeper Rate aakhri column', () {
    final csv = buildRateListCsv([
      Product(barcode: 'B1', name: 'Rice', unit: 'Kg', wholesalePrice: 100, salePrice: 120, shopkeeperPrice: 95),
      Product(barcode: 'B2', name: 'Salt', unit: 'Kg', wholesalePrice: 10, salePrice: 12),
    ]);
    final lines = csv.replaceFirst('\uFEFF', '').trim().split('\n');
    expect(lines.first.endsWith('Shopkeeper Rate'), isTrue);
    expect(lines[1].endsWith(',95'), isTrue);
    expect(lines[2].endsWith(','), isTrue); // set nahi => khali
  });
}
