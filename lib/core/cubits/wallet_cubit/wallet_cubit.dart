import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'wallet_state.dart';

class WalletCubit extends Cubit<PaymentState> {

  WalletCubit() : super(PaymentInitial());

  final Dio dio = Dio();

  String? token;
  int? referenceId;

  bool isProcessing = false;

  void setToken(String t) {
    token = t;
  }

  /// ⭐ ================= ONE STEP + TWO STEP =================
  Future<void> executeBuyOnline({
    required String wallet,
    required int amount,
    required List<Map<String, dynamic>> listitem,
    required String code,
  }) async {

    if (isProcessing) return; // منع تكرار الدفع

    try {

      isProcessing = true;
      emit(PaymentLoading());

      final response = await dio.post(
        "https://wallets-workshop.dev-options.com/api/purchase",
        data: {
          "wallet": wallet,
          "amount": amount,
          "items": jsonEncode(listitem),
          "code": code,
        },
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
            "Content-Type": "application/json",
          },
        ),
      );

      final data = response.data;

      print(data);

      /// ================= JAIB =================


        if (wallet == "jaib") {

          if (response.data["isSuccess"] == true) {

            emit(PaymentSuccess());
            return;
          }

          emit(PaymentError());
        }

      /// ================= FLOOSAK =================
      else if (wallet == "floosak") {

        if (data["isSuccess"] == true) {

          referenceId = data["data"]["wallet_reference_id"];

          /// ⭐ OTP Required
          emit(PaymentOtpRequired(listitem:listitem));

        } else {
          emit(PaymentError());
        }

      }

    } catch (e) {
      emit(PaymentError());
    } finally {
      isProcessing = false;
    }
  }

  /// ⭐ ================= OTP VERIFY =================
  Future<void> executeotpByOnline({
    required String otp,
    required List<Map<String, dynamic>> listitem,
  }) async {

    try {

      if (referenceId == null) {
        emit(PaymentError());
        return;
      }

      emit(PaymentLoading());

      final response = await dio.post(
        "https://wallets-workshop.dev-options.com/api/purchase/confirm-otp",
        data: {
          "wallet_reference_id": referenceId.toString(),
          "otp": otp,
          "items": jsonEncode(listitem),
        },
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
            "Content-Type": "application/json",
          },
        ),
      );

      if (response.data["isSuccess"] == true) {
        emit(PaymentSuccess());
      } else {
        emit(PaymentError());
      }

    } catch (e) {
      emit(PaymentError());
    }
  }
}