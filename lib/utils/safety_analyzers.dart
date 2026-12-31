enum RiskLevel { safe, caution, high }

class RiskAssessment {
  final RiskLevel level;
  final int score; // 0 = safe, 100 = highest risk
  final String headline;
  final List<String> findings;
  final Map<String, String> parsedFields;

  const RiskAssessment({
    required this.level,
    required this.score,
    required this.headline,
    required this.findings,
    this.parsedFields = const {},
  });
}

class SafetyAnalyzers {
  static final _upiRegex = RegExp(r'^[\w.\-]{2,256}@[a-zA-Z]{2,64}$');
  static const _trustedHandles = {
    'okaxis', 'okhdfcbank', 'okicici', 'oksbi', 'ybl', 'ibl', 'axl',
    'paytm', 'upi', 'apl', 'sbi', 'hdfcbank', 'icici', 'kotak', 'paysafe',
  };
  static const _scamKeywords = [
    'refund', 'cashback', 'prize', 'lottery', 'reward', 'kyc',
    'urgent', 'support', 'helpline', 'customer', 'verify', 'claim', 'bonus',
  ];
  static const _shorteners = [
    'bit.ly', 'tinyurl.com', 't.co', 'rb.gy', 'is.gd', 'cutt.ly', 'goo.gl', 'shorturl.at',
  ];
  static const _riskyTlds = ['.xyz', '.top', '.click', '.loan', '.zip', '.gq', '.tk', '.ml', '.cf', '.buzz'];

  static RiskAssessment analyzeUpiId(String input) {
    final vpa = input.trim().toLowerCase();
    if (!_upiRegex.hasMatch(vpa)) {
      return const RiskAssessment(
        level: RiskLevel.high,
        score: 85,
        headline: 'Invalid UPI ID Format',
        findings: ['Expected format: name@bank (e.g. store@okhdfcbank).'],
      );
    }

    final parts = vpa.split('@');
    final userPart = parts[0];
    final handle = parts[1];
    final findings = <String>[];
    int risk = 0;

    if (!_trustedHandles.contains(handle)) {
      risk += 30;
      findings.add('Uncommon bank handle "@$handle" — verify before paying.');
    } else {
      findings.add('Recognized PSP/bank handle "@$handle".');
    }

    for (final kw in _scamKeywords) {
      if (userPart.contains(kw)) {
        risk += 35;
        findings.add('Contains scam-prone keyword "$kw". Verify the payee personally.');
        break;
      }
    }

    if (RegExp(r'\d{6,}').hasMatch(userPart)) {
      risk += 15;
      findings.add('Long numeric sequence in ID — double-check against typos.');
    }

    final clamped = risk.clamp(0, 100);
    final level = clamped >= 50
        ? RiskLevel.high
        : clamped >= 25
            ? RiskLevel.caution
            : RiskLevel.safe;

    return RiskAssessment(
      level: level,
      score: clamped,
      headline: level == RiskLevel.safe
          ? 'Looks Valid — Still Verify Name'
          : level == RiskLevel.caution
              ? 'Caution — Verify Payee Carefully'
              : 'High Risk — Possible Spoof ID',
      findings: findings,
      parsedFields: {'User': userPart, 'Handle': '@$handle'},
    );
  }

  static RiskAssessment analyzeUpiQr(String rawPayload) {
    final payload = rawPayload.trim();
    if (payload.isEmpty) {
      return const RiskAssessment(
        level: RiskLevel.caution,
        score: 40,
        headline: 'Empty QR Payload',
        findings: ['Paste a UPI QR string (starts with upi://pay?...).'],
      );
    }

    final uri = Uri.tryParse(payload);
    if (uri == null || uri.scheme.toLowerCase() != 'upi' || uri.host.toLowerCase() != 'pay') {
      return const RiskAssessment(
        level: RiskLevel.high,
        score: 80,
        headline: 'Not a Standard UPI Payment QR',
        findings: ['Legitimate UPI QR codes start with "upi://pay?". Avoid scanning unknown links or APK prompts.'],
      );
    }

    final pa = uri.queryParameters['pa'] ?? '';
    final pn = uri.queryParameters['pn'] ?? '';
    final am = uri.queryParameters['am'] ?? '';
    final tn = uri.queryParameters['tn'] ?? '';
    final findings = <String>['Scanning this QR initiates a PAYMENT (money leaves your account).'];
    int risk = 0;

    if (pa.isEmpty) {
      risk += 50;
      findings.add('Missing payee UPI ID (pa parameter).');
    } else {
      final vpaCheck = analyzeUpiId(pa);
      risk += (vpaCheck.score * 0.6).round();
      findings.addAll(vpaCheck.findings);
    }

    if (pn.isEmpty) {
      risk += 20;
      findings.add('Payee name (pn) is missing — harder to confirm merchant identity.');
    }

    final parsedAmt = double.tryParse(am);
    if (am.isNotEmpty && parsedAmt != null && parsedAmt > 0) {
      findings.add('Pre-filled amount: ₹${parsedAmt.toStringAsFixed(2)}. Verify before entering PIN.');
      if (parsedAmt >= 10000) {
        risk += 20;
        findings.add('High pre-filled amount (≥ ₹10,000) — check carefully.');
      }
    }

    final lowerNote = tn.toLowerCase();
    for (final kw in _scamKeywords) {
      if (lowerNote.contains(kw)) {
        risk += 35;
        findings.add('Suspicious payment note mentioning "$kw". Never pay to receive refunds/prizes.');
        break;
      }
    }

    final clamped = risk.clamp(0, 100);
    final level = clamped >= 50
        ? RiskLevel.high
        : clamped >= 25
            ? RiskLevel.caution
            : RiskLevel.safe;

    return RiskAssessment(
      level: level,
      score: clamped,
      headline: level == RiskLevel.safe
          ? 'Standard Payment QR — Verify Name'
          : level == RiskLevel.caution
              ? 'Caution — Inspect Details First'
              : 'High Risk QR — Do Not Pay',
      findings: findings,
      parsedFields: {
        if (pa.isNotEmpty) 'UPI ID': pa,
        if (pn.isNotEmpty) 'Payee Name': pn,
        if (am.isNotEmpty) 'Amount': '₹$am',
        if (tn.isNotEmpty) 'Note': tn,
      },
    );
  }

  static RiskAssessment analyzeUrl(String input) {
    var raw = input.trim();
    if (raw.isEmpty) {
      return const RiskAssessment(
        level: RiskLevel.caution,
        score: 40,
        headline: 'Enter a URL to Inspect',
        findings: ['Paste a link from SMS, email, or WhatsApp to check for red flags.'],
      );
    }
    if (!raw.contains('://')) raw = 'https://$raw';

    final uri = Uri.tryParse(raw);
    if (uri == null || uri.host.isEmpty) {
      return const RiskAssessment(
        level: RiskLevel.high,
        score: 80,
        headline: 'Malformed or Obfuscated Link',
        findings: ['Could not parse a valid domain name.'],
      );
    }

    final host = uri.host.toLowerCase();
    final full = raw.toLowerCase();
    final findings = <String>[];
    int risk = 0;

    if (uri.scheme == 'http') {
      risk += 25;
      findings.add('Uses insecure HTTP instead of HTTPS.');
    } else {
      findings.add('Uses HTTPS encryption (note: scammers can use HTTPS too).');
    }

    if (RegExp(r'^\d{1,3}(\.\d{1,3}){3}$').hasMatch(host)) {
      risk += 50;
      findings.add('Uses a raw IP address instead of a bank/company domain.');
    }

    for (final s in _shorteners) {
      if (host == s || host.endsWith('.$s')) {
        risk += 40;
        findings.add('Shortened URL ($s) hides the real destination.');
        break;
      }
    }

    for (final tld in _riskyTlds) {
      if (host.endsWith(tld)) {
        risk += 35;
        findings.add('Uses a high-risk domain ending ($tld).');
        break;
      }
    }

    if (full.endsWith('.apk') || full.contains('.apk?')) {
      risk += 60;
      findings.add('Points to an APK download — NEVER install payment apps outside Play Store.');
    }

    for (final kw in _scamKeywords) {
      if (host.contains(kw) || uri.path.toLowerCase().contains(kw)) {
        risk += 25;
        findings.add('Contains urgency/phishing term "$kw".');
        break;
      }
    }

    if (host.endsWith('.gov.in') || host.endsWith('.rbi.org.in') || host.endsWith('.npci.org.in')) {
      risk = (risk - 30).clamp(0, 100);
      findings.add('Official Indian government/regulatory domain detected.');
    }

    final clamped = risk.clamp(0, 100);
    final level = clamped >= 50
        ? RiskLevel.high
        : clamped >= 25
            ? RiskLevel.caution
            : RiskLevel.safe;

    return RiskAssessment(
      level: level,
      score: clamped,
      headline: level == RiskLevel.safe
          ? 'No Major Red Flags Detected'
          : level == RiskLevel.caution
              ? 'Caution — Verify Before Opening'
              : 'High Risk — Likely Phishing Link',
      findings: findings,
      parsedFields: {'Domain': host, 'Protocol': uri.scheme.toUpperCase()},
    );
  }
}
