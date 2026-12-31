import 'package:flutter_test/flutter_test.dart';
import 'package:paysafe/utils/safety_analyzers.dart';

void main() {
  group('SafetyAnalyzers', () {
    test('flags invalid and suspicious UPI IDs', () {
      expect(SafetyAnalyzers.analyzeUpiId('not-a-vpa').level, RiskLevel.high);
      expect(SafetyAnalyzers.analyzeUpiId('kycrefund@unknownbank').level, RiskLevel.high);
      expect(SafetyAnalyzers.analyzeUpiId('freshmart@okhdfcbank').level, RiskLevel.safe);
    });

    test('parses valid and scam UPI QR payloads', () {
      final safe = SafetyAnalyzers.analyzeUpiQr(
        'upi://pay?pa=freshmart@okhdfcbank&pn=FreshMart&am=250&tn=Groceries',
      );
      expect(safe.level, RiskLevel.safe);
      expect(safe.parsedFields['Payee Name'], 'FreshMart');

      final scam = SafetyAnalyzers.analyzeUpiQr(
        'upi://pay?pa=kycrefund999999@unknown&am=15000&tn=Instant%20Refund',
      );
      expect(scam.level, RiskLevel.high);
    });

    test('detects phishing links and trusts official domains', () {
      expect(SafetyAnalyzers.analyzeUrl('https://cybercrime.gov.in').level, RiskLevel.safe);
      expect(SafetyAnalyzers.analyzeUrl('http://bit.ly/bank-kyc-update.apk').level, RiskLevel.high);
      expect(SafetyAnalyzers.analyzeUrl('http://192.168.1.5/verify').level, RiskLevel.high);
    });
  });
}
