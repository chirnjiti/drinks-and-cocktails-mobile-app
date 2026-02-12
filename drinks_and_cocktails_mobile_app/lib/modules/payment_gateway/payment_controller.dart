// import 'package:flutter/foundation.dart';
// import 'package:get/get.dart';
// import 'package:razorpay_flutter/razorpay_flutter.dart';

// class PaymentController extends GetxController {
//   late Razorpay _razorpay;

//   @override
//   void onInit() {
//     super.onInit();

//     _razorpay = Razorpay();

//     _razorpay.on(
//         Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
//     _razorpay.on(
//         Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
//     _razorpay.on(
//         Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
//   }

//   // // Open Razorpay Checkout
//   // void openCheckout() {
//   //   var options = {
//   //     // 'key': 'rzp_test_xxxxxx', // your key
//   //     'amount': 50000, // ₹500 in paise
//   //     'name': 'Demo App',
//   //     'description': 'Order Payment',
//   //     'prefill': {
//   //       'contact': '7065175245',
//   //     }
//   //   };

//   //   _razorpay.open(options);
//   // }

  

//   // Success Callback
//   void _handlePaymentSuccess(PaymentSuccessResponse response) {
//     debugPrint("Payment Success: ${response.paymentId}");
//     Get.snackbar("Success", "Payment Successful");
//   }

//   // Error Callback
//   void _handlePaymentError(PaymentFailureResponse response) {
//     debugPrint(
//         "Payment Failed: ${response.code} | ${response.message}");
//     Get.snackbar("Failed", "Payment Failed");
//   }

//   // External Wallet Callback
//   void _handleExternalWallet(ExternalWalletResponse response) {
//     debugPrint("Wallet Used: ${response.walletName}");
//   }

//   @override
//   void onClose() {
//     _razorpay.clear();
//     super.onClose();
//   }
// }
