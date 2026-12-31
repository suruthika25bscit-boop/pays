import 'package:flutter/material.dart';

enum TransactionType { sent, received, topUp, bill }

enum TransactionStatus { completed, pending, failed }

class PayContact {
  final String id;
  final String name;
  final String handle;
  final Color color;

  const PayContact({
    required this.id,
    required this.name,
    required this.handle,
    required this.color,
  });

  String get initials {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.substring(0, name.length >= 2 ? 2 : 1).toUpperCase();
  }
}

class TransactionItem {
  final String id;
  final String title;
  final String subtitle;
  final String category;
  final double amount;
  final DateTime date;
  final TransactionType type;
  final TransactionStatus status;
  final String reference;

  const TransactionItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.amount,
    required this.date,
    required this.type,
    this.status = TransactionStatus.completed,
    required this.reference,
  });

  bool get isCredit => type == TransactionType.received || type == TransactionType.topUp;
}

class BankCard {
  final String id;
  final String holderName;
  final String last4;
  final String expiry;
  final String network;
  final double balance;
  final double monthlyLimit;
  final double monthlySpent;
  final List<Color> gradient;
  final bool isFrozen;

  const BankCard({
    required this.id,
    required this.holderName,
    required this.last4,
    required this.expiry,
    required this.network,
    required this.balance,
    required this.monthlyLimit,
    required this.monthlySpent,
    required this.gradient,
    this.isFrozen = false,
  });

  BankCard copyWith({bool? isFrozen, double? balance, double? monthlySpent}) {
    return BankCard(
      id: id,
      holderName: holderName,
      last4: last4,
      expiry: expiry,
      network: network,
      balance: balance ?? this.balance,
      monthlyLimit: monthlyLimit,
      monthlySpent: monthlySpent ?? this.monthlySpent,
      gradient: gradient,
      isFrozen: isFrozen ?? this.isFrozen,
    );
  }
}

class NotificationItem {
  final String id;
  final String title;
  final String body;
  final DateTime time;
  final bool isRead;

  const NotificationItem({
    required this.id,
    required this.title,
    required this.body,
    required this.time,
    this.isRead = false,
  });

  NotificationItem copyWith({bool? isRead}) {
    return NotificationItem(
      id: id,
      title: title,
      body: body,
      time: time,
      isRead: isRead ?? this.isRead,
    );
  }
}
