import 'package:dngo/core/models/seller_order_model.dart';
import 'package:dngo/core/services/revenue_service.dart';
import 'package:dngo/core/services/seller_order_service.dart';
import 'package:dngo/feature/seller/revenue/presentation/cubit/revenue_cubit.dart';
import 'package:dngo/feature/seller/revenue/presentation/cubit/revenue_state.dart';
import 'package:dngo/feature/seller/revenue/presentation/screen/revenue_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeRevenueService extends RevenueService {
  @override
  Future<Map<String, dynamic>> getRevenue({
    required String fromDate,
    required String toDate,
  }) async {
    return {'tong_doanh_thu': 0, 'chi_tiet': <Map<String, dynamic>>[]};
  }
}

class _FakeSellerOrderService extends SellerOrderService {
  @override
  Future<SellerOrdersResponse> getOrders({
    int page = 1,
    int limit = 10,
    String? status,
    String? maGianHang,
  }) async {
    return SellerOrdersResponse(
      success: true,
      items: const [],
      pagination: PaginationInfo(
        page: 1,
        limit: limit,
        total: 0,
        totalPages: 0,
      ),
    );
  }
}

class _TestSellerRevenueCubit extends SellerRevenueCubit {
  _TestSellerRevenueCubit()
    : super(
        revenueService: _FakeRevenueService(),
        orderService: _FakeSellerOrderService(),
      );

  void setTestState(SellerRevenueState newState) {
    emit(newState);
  }
}

void main() {
  testWidgets('tapping the date selector opens the date range picker', (
    tester,
  ) async {
    final cubit = _TestSellerRevenueCubit();

    await tester.pumpWidget(
      BlocProvider<SellerRevenueCubit>.value(
        value: cubit,
        child: const MaterialApp(home: SellerRevenueView()),
      ),
    );

    cubit.setTestState(
      SellerRevenueState(
        isLoading: false,
        selectedDateFilter: DateFilter.custom,
        customStartDate: DateTime(2026, 4, 1),
        customEndDate: DateTime(2026, 4, 23),
      ),
    );

    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.calendar_today));
    await tester.pumpAndSettle();

    expect(find.byType(DateRangePickerDialog), findsOneWidget);
  });
}
