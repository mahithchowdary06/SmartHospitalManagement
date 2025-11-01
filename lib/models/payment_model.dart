import 'package:cloud_firestore/cloud_firestore.dart';

class PaymentModel {
  final String id;
  final String appointmentId;
  final String patientId;
  final double amount;
  final String currency;
  final String paymentMethod;
  final String transactionStatus;
  final DateTime transactionDate;
  final String? invoiceUrl;

  PaymentModel({
    required this.id,
    required this.appointmentId,
    required this.patientId,
    required this.amount,
    this.currency = "USD",
    required this.paymentMethod,
    required this.transactionStatus,
    required this.transactionDate,
    this.invoiceUrl,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['id'] ?? json['payment_id'] ?? '',
      appointmentId: json['appointmentId'] ?? json['appointment_id'] ?? '',
      patientId: json['patientId'] ?? json['patient_id'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      currency: json['currency'] ?? 'USD',
      paymentMethod: json['paymentMethod'] ?? json['payment_method'] ?? '',
      transactionStatus: json['transactionStatus'] ?? json['transaction_status'] ?? 'pending',
      transactionDate: json['transactionDate'] != null 
          ? (json['transactionDate'] is Timestamp 
              ? (json['transactionDate'] as Timestamp).toDate() 
              : DateTime.parse(json['transactionDate'].toString()))
          : DateTime.now(),
      invoiceUrl: json['invoiceUrl'] ?? json['invoice_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'payment_id': id,
      'appointment_id': appointmentId,
      'patient_id': patientId,
      'amount': amount,
      'currency': currency,
      'payment_method': paymentMethod,
      'transaction_status': transactionStatus,
      'transaction_date': transactionDate,
      'invoice_url': invoiceUrl,
    };
  }
}