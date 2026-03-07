abstract class PaymentState {}

class PaymentInitial extends PaymentState {}

class PaymentLoading extends PaymentState {}

class PaymentSuccess extends PaymentState {}

class PaymentError extends PaymentState {}

/// ⭐ FLOOSAK ONLY
class PaymentOtpRequired extends PaymentState {
  final List<Map<String, dynamic>> listitem;

  PaymentOtpRequired({required this.listitem});
}