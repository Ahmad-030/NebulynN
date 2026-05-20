import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  late final WebViewController _controller;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(
        onPageFinished: (_) => setState(() => _loading = false),
      ))
      ..loadHtmlString(_privacyHtml());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0825),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1035),
        elevation: 0,
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white70),
        ),
        title: Text(
          'PRIVACY POLICY',
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                fontSize: 16,
                letterSpacing: 2,
              ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_loading)
            const Center(
              child: CircularProgressIndicator(color: Color(0xFFB39DDB)),
            ),
        ],
      ),
    );
  }

  String _privacyHtml() => '''
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Privacy Policy – NebulynN</title>
<style>
  * { margin: 0; padding: 0; box-sizing: border-box; }
  body {
    background: #0D0825;
    color: #E0E8FF;
    font-family: 'Segoe UI', Arial, sans-serif;
    font-size: 14px;
    line-height: 1.75;
    padding: 24px 20px 48px;
  }
  h1 {
    color: #B39DDB;
    font-size: 22px;
    letter-spacing: 1px;
    margin-bottom: 4px;
  }
  .subtitle {
    color: #87CEEB;
    font-size: 12px;
    margin-bottom: 28px;
  }
  h2 {
    color: #ADD8E6;
    font-size: 15px;
    margin-top: 24px;
    margin-bottom: 6px;
    letter-spacing: 0.5px;
  }
  p { margin-bottom: 10px; color: #C0CCEE; }
  a { color: #87CEEB; }
  .badge {
    display: inline-block;
    background: rgba(179,157,219,0.15);
    border: 1px solid rgba(179,157,219,0.3);
    border-radius: 20px;
    padding: 4px 14px;
    font-size: 11px;
    color: #B39DDB;
    margin-bottom: 24px;
  }
  hr { border: none; border-top: 1px solid rgba(255,255,255,0.08); margin: 20px 0; }
  footer { margin-top: 36px; color: rgba(255,255,255,0.25); font-size: 11px; text-align: center; }
</style>
</head>
<body>
<h1>Privacy Policy</h1>
<div class="subtitle">NebulynN – Cosmic Catch Arcade</div>
<div class="badge">Effective Date: May 2026</div>

<p>Orom Vtin ("we", "our", or "us") built the <strong>NebulynN</strong> app as a free Arcade game. This page informs you of our policies regarding the collection, use, and disclosure of personal information.</p>

<h2>1. Information We Do Not Collect</h2>
<p>NebulynN does <strong>not</strong> collect, transmit, or share any personal data. The app requires <strong>no permissions</strong> and operates fully offline. No account or login is required.</p>

<h2>2. Data Stored Locally</h2>
<p>The following data is stored only on your device using local storage (SharedPreferences) and is never transmitted:</p>
<p>• High scores and game progress<br>• Achievement unlock status<br>• Audio settings (volume, on/off)<br>• App preferences</p>
<p>This data remains on your device and is deleted when you uninstall the app.</p>

<h2>3. No Third-Party Services</h2>
<p>NebulynN does not use analytics, advertising SDKs, crash reporting, or any third-party services that collect data.</p>

<h2>4. Children's Privacy</h2>
<p>NebulynN does not knowingly collect data from children under 13. As the app collects no data at all, it is safe for all ages.</p>

<h2>5. No Internet Permission</h2>
<p>The app does not request internet or network access permissions. All gameplay and features are fully offline.</p>

<h2>6. Changes to This Policy</h2>
<p>If we update this Privacy Policy, changes will be reflected in the app. We encourage you to review this policy periodically.</p>

<h2>7. Contact Us</h2>
<p>If you have any questions about this Privacy Policy, please contact us at:<br>
<a href="mailto:gabeovtin@gmail.com">gabeovtin@gmail.com</a></p>

<hr>
<footer>© 2026 Orom Vtin · All rights reserved</footer>
</body>
</html>
''';
}
