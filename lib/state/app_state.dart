import 'dart:math';
import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../services/auth_service.dart';

class AppState extends ChangeNotifier {
  final AuthService authService = AuthService();
  AuthUser? currentUser;

  bool isAuthenticated = false;
  ThemeMode themeMode = ThemeMode.system;
  bool get isDarkMode => themeMode == ThemeMode.dark;
  bool hideBalance = false;
  bool biometricEnabled = true;
  bool twoFactorEnabled = true;
  bool dailyTipsEnabled = true;
  bool qrReminderEnabled = true;
  bool weeklyCheckupEnabled = false;
  int _tipIndex = 0;
  int currentTab = 0;

  static const List<String> safetyReminderTips = [
    'Never enter your UPI PIN to receive money or claim cashback.',
    'Check the bank-verified merchant name before approving any QR payment.',
    'Banks never ask for OTP, PIN, or remote screen-sharing apps on calls.',
    'Decline unknown collect requests labelled "Refund" or "Prize Won".',
    'Save 1930 in your contacts for instant National Cybercrime reporting.',
  ];

  String get currentSafetyTip => safetyReminderTips[_tipIndex % safetyReminderTips.length];

  double walletBalance = 48250.00;
  int bestQuizScore = 0;
  final Set<String> completedModules = {};
  final Set<String> bookmarkedModuleIds = {};
  final List<PayContact> contacts = List.of(MockData.contacts);
  final List<BankCard> cards = List.of(MockData.cards);
  final List<TransactionItem> transactions = List.of(MockData.transactions);
  final List<NotificationItem> notifications = List.of(MockData.notifications);

  int get unreadNotifications => notifications.where((n) => !n.isRead).length;

  double get monthlyIncome => transactions
      .where((t) => t.isCredit)
      .fold(0.0, (sum, item) => sum + item.amount);

  double get monthlyExpense => transactions
      .where((t) => !t.isCredit)
      .fold(0.0, (sum, item) => sum + item.amount);

  AuthResult loginUser({required String email, required String password}) {
    final result = authService.login(email: email, password: password);
    if (result.success) {
      currentUser = result.user;
      isAuthenticated = true;
      currentTab = 0;
      notifyListeners();
    }
    return result;
  }

  AuthResult registerUser({
    required String name,
    required String email,
    required String phone,
    required String upiId,
    required String password,
  }) {
    final result = authService.register(
      name: name,
      email: email,
      phone: phone,
      upiId: upiId,
      password: password,
    );
    if (result.success) {
      currentUser = result.user;
      isAuthenticated = true;
      currentTab = 0;
      notifyListeners();
    }
    return result;
  }

  void signIn() {
    currentUser = authService.demoUser;
    isAuthenticated = true;
    currentTab = 0;
    notifyListeners();
  }

  void signOut() {
    currentUser = null;
    isAuthenticated = false;
    notifyListeners();
  }

  void setTab(int index) {
    currentTab = index;
    notifyListeners();
  }

  void toggleDarkMode() {
    themeMode = themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    themeMode = mode;
    notifyListeners();
  }

  void toggleBalanceVisibility() {
    hideBalance = !hideBalance;
    notifyListeners();
  }

  void toggleBiometric(bool value) {
    biometricEnabled = value;
    notifyListeners();
  }

  void toggleTwoFactor(bool value) {
    twoFactorEnabled = value;
    notifyListeners();
  }

  void toggleModuleComplete(String moduleId) {
    if (completedModules.contains(moduleId)) {
      completedModules.remove(moduleId);
    } else {
      completedModules.add(moduleId);
    }
    notifyListeners();
  }

  void toggleBookmark(String moduleId) {
    if (bookmarkedModuleIds.contains(moduleId)) {
      bookmarkedModuleIds.remove(moduleId);
    } else {
      bookmarkedModuleIds.add(moduleId);
    }
    notifyListeners();
  }

  void updateBestQuizScore(int score) {
    if (score > bestQuizScore) {
      bestQuizScore = score;
      notifyListeners();
    }
  }

  String _generateRef() {
    final n = Random().nextInt(9000) + 1000;
    return 'PSF${DateTime.now().year}${DateTime.now().month.toString().padLeft(2, '0')}$n';
  }

  bool sendMoney({
    required PayContact contact,
    required double amount,
    required String note,
  }) {
    if (amount <= 0 || amount > walletBalance) return false;
    walletBalance -= amount;
    transactions.insert(
      0,
      TransactionItem(
        id: 't${DateTime.now().millisecondsSinceEpoch}',
        title: contact.name,
        subtitle: note.isEmpty ? 'Instant transfer' : note,
        category: 'Transfer',
        amount: amount,
        date: DateTime.now(),
        type: TransactionType.sent,
        reference: _generateRef(),
      ),
    );
    notifications.insert(
      0,
      NotificationItem(
        id: 'n${DateTime.now().millisecondsSinceEpoch}',
        title: 'Money Sent',
        body: 'Sent ₹${amount.toStringAsFixed(2)} to ${contact.name}.',
        time: DateTime.now(),
      ),
    );
    notifyListeners();
    return true;
  }

  void requestMoney({
    required PayContact contact,
    required double amount,
    required String note,
  }) {
    if (amount <= 0) return;
    notifications.insert(
      0,
      NotificationItem(
        id: 'n${DateTime.now().millisecondsSinceEpoch}',
        title: 'Payment Request Sent',
        body: 'Requested ₹${amount.toStringAsFixed(2)} from ${contact.name}.',
        time: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void addFunds(double amount) {
    if (amount <= 0) return;
    walletBalance += amount;
    transactions.insert(
      0,
      TransactionItem(
        id: 't${DateTime.now().millisecondsSinceEpoch}',
        title: 'Wallet Top Up',
        subtitle: 'Instant bank transfer',
        category: 'Top Up',
        amount: amount,
        date: DateTime.now(),
        type: TransactionType.topUp,
        reference: _generateRef(),
      ),
    );
    notifyListeners();
  }

  void toggleCardFreeze(String cardId) {
    final idx = cards.indexWhere((c) => c.id == cardId);
    if (idx == -1) return;
    cards[idx] = cards[idx].copyWith(isFrozen: !cards[idx].isFrozen);
    notifyListeners();
  }

  void addVirtualCard(String network, double limit) {
    final last4 = (Random().nextInt(9000) + 1000).toString();
    final palettes = [
      const [Color(0xFF312E81), Color(0xFF4F46E5)],
      const [Color(0xFF7C2D12), Color(0xFFEA580C)],
      const [Color(0xFF134E4A), Color(0xFF0D9488)],
    ];
    cards.add(
      BankCard(
        id: 'card${DateTime.now().millisecondsSinceEpoch}',
        holderName: MockData.userName.toUpperCase(),
        last4: last4,
        expiry: '12/30',
        network: network,
        balance: 0,
        monthlyLimit: limit,
        monthlySpent: 0,
        gradient: palettes[cards.length % palettes.length],
      ),
    );
    notifyListeners();
  }

  void markAllNotificationsRead() {
    for (var i = 0; i < notifications.length; i++) {
      notifications[i] = notifications[i].copyWith(isRead: true);
    }
    notifyListeners();
  }

  void markNotificationRead(String id) {
    final idx = notifications.indexWhere((n) => n.id == id);
    if (idx == -1) return;
    notifications[idx] = notifications[idx].copyWith(isRead: true);
    notifyListeners();
  }

  void setDailyTipsEnabled(bool value) {
    dailyTipsEnabled = value;
    notifyListeners();
  }

  void setQrReminderEnabled(bool value) {
    qrReminderEnabled = value;
    notifyListeners();
  }

  void setWeeklyCheckupEnabled(bool value) {
    weeklyCheckupEnabled = value;
    notifyListeners();
  }

  String sendSafetyReminderNotification() {
    _tipIndex = (_tipIndex + 1) % safetyReminderTips.length;
    final tip = currentSafetyTip;
    notifications.insert(
      0,
      NotificationItem(
        id: 'tip_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Safety Reminder',
        body: tip,
        time: DateTime.now(),
      ),
    );
    notifyListeners();
    return tip;
  }
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState state,
    required super.child,
  }) : super(notifier: state);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'No AppStateScope found in context');
    return scope!.notifier!;
  }
}

String formatCurrency(double amount) {
  final fixed = amount.toStringAsFixed(2);
  final parts = fixed.split('.');
  final whole = parts[0];
  final buffer = StringBuffer();
  for (int i = 0; i < whole.length; i++) {
    final reverseIndex = whole.length - i;
    buffer.write(whole[i]);
    if (reverseIndex > 1 && reverseIndex % 3 == 1) {
      buffer.write(',');
    }
  }
  return '₹${buffer.toString()}.${parts[1]}';
}

String formatShortDate(DateTime date) {
  final now = DateTime.now();
  final diff = now.difference(date);
  if (diff.inMinutes < 1) return 'Just now';
  if (diff.inHours < 1) return '${diff.inMinutes}m ago';
  if (diff.inDays < 1) return '${diff.inHours}h ago';
  if (diff.inDays == 1) return 'Yesterday';
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  return '${date.day} ${months[date.month - 1]}';
}
