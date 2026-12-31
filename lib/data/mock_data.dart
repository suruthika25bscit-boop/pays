import 'package:flutter/material.dart';
import '../models/models.dart';

class MockData {
  static const String userName = 'Suruthika R';
  static const String userHandle = '@suruthika.pay';
  static const String userEmail = 'suruthika@paysafe.app';
  static const String accountNumber = 'PSAF •••• 4829';

  static final List<PayContact> contacts = [
    const PayContact(id: 'c1', name: 'Aarav Kumar', handle: '@aarav.k', color: Color(0xFF1E4D8C)),
    const PayContact(id: 'c2', name: 'Diya Nair', handle: '@diya.n', color: Color(0xFF0FA968)),
    const PayContact(id: 'c3', name: 'Karthik Raj', handle: '@karthik.r', color: Color(0xFF6D28D9)),
    const PayContact(id: 'c4', name: 'Meera Menon', handle: '@meera.m', color: Color(0xFFD97706)),
    const PayContact(id: 'c5', name: 'Rohan Das', handle: '@rohan.d', color: Color(0xFFBE185D)),
  ];

  static final List<BankCard> cards = [
    const BankCard(
      id: 'card1',
      holderName: 'SURUTHIKA R',
      last4: '4829',
      expiry: '08/29',
      network: 'VISA',
      balance: 48250.00,
      monthlyLimit: 75000.00,
      monthlySpent: 21430.00,
      gradient: [Color(0xFF0F2C59), Color(0xFF1E4D8C)],
    ),
    const BankCard(
      id: 'card2',
      holderName: 'SURUTHIKA R',
      last4: '9104',
      expiry: '12/28',
      network: 'MASTERCARD',
      balance: 14600.00,
      monthlyLimit: 40000.00,
      monthlySpent: 9850.00,
      gradient: [Color(0xFF065F46), Color(0xFF0FA968)],
    ),
  ];

  static final List<TransactionItem> transactions = [
    TransactionItem(
      id: 't1',
      title: 'Aarav Kumar',
      subtitle: 'Lunch split',
      category: 'Transfer',
      amount: 650.00,
      date: DateTime.now().subtract(const Duration(hours: 2)),
      type: TransactionType.sent,
      reference: 'PSF20261231001',
    ),
    TransactionItem(
      id: 't2',
      title: 'Monthly Salary',
      subtitle: 'Direct deposit',
      category: 'Income',
      amount: 45000.00,
      date: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
      type: TransactionType.received,
      reference: 'PSF20261230088',
    ),
    TransactionItem(
      id: 't3',
      title: 'Electric Utility',
      subtitle: 'Auto bill pay',
      category: 'Bills',
      amount: 1840.00,
      date: DateTime.now().subtract(const Duration(days: 2)),
      type: TransactionType.bill,
      reference: 'PSF20261229014',
    ),
    TransactionItem(
      id: 't4',
      title: 'Wallet Top Up',
      subtitle: 'HDFC Bank •••• 3120',
      category: 'Top Up',
      amount: 5000.00,
      date: DateTime.now().subtract(const Duration(days: 3)),
      type: TransactionType.topUp,
      reference: 'PSF20261228042',
    ),
    TransactionItem(
      id: 't5',
      title: 'Diya Nair',
      subtitle: 'Project books',
      category: 'Transfer',
      amount: 1200.00,
      date: DateTime.now().subtract(const Duration(days: 4)),
      type: TransactionType.received,
      reference: 'PSF20261227019',
    ),
    TransactionItem(
      id: 't6',
      title: 'Cloud Storage',
      subtitle: 'Monthly plan',
      category: 'Subscription',
      amount: 199.00,
      date: DateTime.now().subtract(const Duration(days: 5)),
      type: TransactionType.bill,
      reference: 'PSF20261226003',
    ),
  ];

  static final List<NotificationItem> notifications = [
    NotificationItem(
      id: 'n1',
      title: 'Payment Received',
      body: 'You received ₹45,000.00 from Monthly Salary.',
      time: DateTime.now().subtract(const Duration(days: 1)),
    ),
    NotificationItem(
      id: 'n2',
      title: 'Security Alert',
      body: 'New Android device sign-in approved.',
      time: DateTime.now().subtract(const Duration(days: 2)),
    ),
    NotificationItem(
      id: 'n3',
      title: 'Bill Paid',
      body: 'Electric Utility bill of ₹1,840.00 completed.',
      time: DateTime.now().subtract(const Duration(days: 2)),
      isRead: true,
    ),
  ];
}
