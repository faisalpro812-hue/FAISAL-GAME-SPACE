import 'dart:async';
import 'package:external_app_launcher/external_app_launcher.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const FaisalRedGameSpaceApp());
}

class FaisalRedGameSpaceApp extends StatelessWidget {
  const FaisalRedGameSpaceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Faisal Pro Game Space',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF070709),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFF1744),
          secondary: Color(0xFFD50000),
        ),
      ),
      home: const KeyLockScreen(),
    );
  }
}

class KeyLockScreen extends StatefulWidget {
  const KeyLockScreen({super.key});

  @override
  State<KeyLockScreen> createState() => _KeyLockScreenState();
}

class _KeyLockScreenState extends State<KeyLockScreen> {
  final TextEditingController _keyController = TextEditingController();
  String _errorMessage = '';

  void _verifyKey() {
    final entered = _keyController.text.trim();
    if (entered == 'faisalpro') {
      setState(() => _errorMessage = '');
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const RedGameSpaceHubScreen()),
      );
    } else {
      setState(() {
        _errorMessage = 'Galat key! Sahi key daalein.';
      });
    }
  }

  @override
  void dispose() {
    _keyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 420),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF121216),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFFFF1744).withOpacity(0.55),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF1744).withOpacity(0.14),
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFFFF1744)),
                  ),
                  child: const Icon(
                    Icons.sports_esports,
                    size: 44,
                    color: Color(0xFFFF1744),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'FAISAL PRO GAME SPACE',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Key enter karke Red & Black hub kholein',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _keyController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Enter Key',
                    hintText: 'Key daalein',
                    filled: true,
                    fillColor: const Color(0xFF070709),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFFFF1744),
                        width: 1.5,
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onSubmitted: (_) => _verifyKey(),
                ),
                if (_errorMessage.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Text(
                    _errorMessage,
                    style: const TextStyle(
                      color: Color(0xFFFF5252),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _verifyKey,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF1744),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'UNLOCK HUB',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class RedGameSpaceHubScreen extends StatefulWidget {
  const RedGameSpaceHubScreen({super.key});

  @override
  State<RedGameSpaceHubScreen> createState() => _RedGameSpaceHubScreenState();
}

class _RedGameSpaceHubScreenState extends State<RedGameSpaceHubScreen> {
  final List<Map<String, dynamic>> _gameHub = const [ // Replace with your actual data type
    {
      'title': 'Free Fire MAX',
      'packageName': 'com.dts.freefiremax',
      'playtime': 'Pro Gamer Ready • Fast Launch',
      'tag': 'BATTLE ROYALE',
    },
    {
      'title': 'Clash Squad Arena',
      'packageName': 'com.dts.freefiremax',
      'playtime': 'Reflex & Gloo Timing Hub',
      'tag': '4V4 ARENA',
    },
    {
      'title': 'Training Ground',
      'packageName': 'com.dts.freefiremax',
      'playtime': 'Drag & Headshot Practice Hub',
      'tag': 'DRILL ZONE',
    },
  ];

  int _selectedIndex = 0;
  String _perfMode = 'Pro Gamer';
  String _deviceTier = 'Auto (Screen Based)';
  bool _headshotBoostActive = false;
  double _fireDragSpeed = 0.75;

  bool _isHoldingGlooTrigger = false;
  int _glooTriggerCount = 0;
  Timer? _glooHoldTimer;

  double _dragProgress = 0.0;
  String _statusText =
      'Gloo Trigger ko dabaye rakhein ya Headshot Boost / Fire Drag trigger use karein.';

  Map<String, int> _sensiValues = {
    'General': 185,
    'Red Dot': 177,
    '2x Scope': 170,
    '4x Scope': 163,
    'Sniper': 130,
  };

  bool _isLaunching = false;

  Map<String, String> get _currentGame => _gameHub[_selectedIndex];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _generateSensitivity(showSnack: false);
    });
  }

  void _generateSensitivity({bool showSnack = true}) {
    final width = MediaQuery.of(context).size.width;
    int base = 182;

    if (_deviceTier == 'Low / Budget') {
      base = 194;
    } else if (_deviceTier == 'Mid Range') {
      base = 185;
    } else if (_deviceTier == 'High / Gaming') {
      base = 174;
    } else {
      if (width < 380) {
        base = 192;
      } else if (width < 420) {
        base = 184;
      } else {
        base = 178;
      }
    }

    if (_headshotBoostActive) {
      base = (base + 4).clamp(100, 200);
    }

    if (_perfMode == 'Pro Gamer') {
      base = (base + 2).clamp(100, 200);
    } else if (_perfMode == 'Power saving') {
      base = (base - 6).clamp(100, 200);
    }

    setState(() {
      _sensiValues = {
        'General': base.clamp(100, 200),
        'Red Dot': (base - 7).clamp(100, 200),
        '2x Scope': (base - 14).clamp(100, 200),
        '4x Scope': (base - 21).clamp(100, 200),
        'Sniper': (base - 52).clamp(80, 200),
      };
    });

    if (showSnack && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Color(0xFF1C1014),
          content: Text('Device sensitivity generate ho gayi hai.'),
        ),
      );
    }
  }

  Future<void> _copySensitivity() async {
    final text = _sensiValues.entries
        .map((e) => '${e.key}: ${e.value}')
        .join(' | ');
    await Clipboard.setData(ClipboardData(text: text));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Color(0xFF1C1014),
          content: Text('Sensitivity copy ho gayi hai.'),
        ),
      );
    }
  }

  void _startHoldGlooTrigger() {
    _glooHoldTimer?.cancel();
    setState(() {
      _isHoldingGlooTrigger = true;
      _glooTriggerCount++;
      _statusText =
          'Gloo Trigger ACTIVE (Daba hua hai) — Fast Gloo pulse chal raha hai.';
    });

    final intervalMs = _headshotBoostActive ? 85 : 130;
    _glooHoldTimer = Timer.periodic(Duration(milliseconds: intervalMs), (_) {
      if (!mounted || !_isHoldingGlooTrigger) return;
      setState(() {
        _glooTriggerCount++;
      });
    });
  }

  void _stopHoldGlooTrigger() {
    _glooHoldTimer?.cancel();
    if (!mounted) return;
    setState(() {
      _isHoldingGlooTrigger = false;
      _statusText =
          'Gloo Trigger RELEASED — Total gloo pulses: $_glooTriggerCount.';
    });
  }

  void _toggleHeadshotBoost() {
    setState(() {
      _headshotBoostActive = !_headshotBoostActive;
      _statusText = _headshotBoostActive
          ? 'Headshot Boost ON — Fast UI mode & higher drag readiness active.'
          : 'Headshot Boost OFF — Normal mode active.';
    });
    _generateSensitivity(showSnack: false);
  }

  Future<void> _launchSelectedGame() async {
    if (_isLaunching) return;
    setState(() => _isLaunching = true);

    final pkg = _currentGame['packageName'] ?? 'com.dts.freefiremax';
    final name = _currentGame['title'] ?? 'Game';

    try {
      final isInstalled = await LaunchApp.isAppInstalled(
        androidPackageName: pkg,
      );

      if (isInstalled == true) {
        await LaunchApp.openApp(
          androidPackageName: pkg,
          openStore: false,
        );
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: const Color(0xFF2B0B12),
            content: Text('$name ($pkg) is phone mein install nahi mila.'),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: const Color(0xFF2B0B12),
            content: Text('Launch error: $e'),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLaunching = false);
      }
    }
  }

  @override
  void dispose() {
    _glooHoldTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dragSpeedPercent = (_fireDragSpeed * 100).round();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0C0C10),
        title: const Row(
          children: [
            Icon(Icons.local_fire_department, color: Color(0xFFFF1744)),
            SizedBox(width: 10),
            Text('Faisal Red Game Space'),
          ],
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            color: const Color(0xFF18181E),
            onSelected: (value) {
              setState(() => _perfMode = value);
              _generateSensitivity(showSnack: false);
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'Power saving', child: Text('Power saving')),
              PopupMenuItem(value: 'Balanced', child: Text('Balanced')),
              PopupMenuItem(value: 'Pro Gamer', child: Text('Pro Gamer')),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SizedBox(
            height: 56,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _gameHub.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final item = _gameHub[index];
                final selected = index == _selectedIndex;
                return GestureDetector(
                  onTap: () => setState(() => _selectedIndex = index),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: selected
                          ? const Color(0xFFFF1744).withOpacity(0.2)
                          : const Color(0xFF121216),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: selected
                            ? const Color(0xFFFF1744)
                            : Colors.white12,
                        width: selected ? 2 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.sports_esports,
                          color: selected
                              ? const Color(0xFFFF1744)
                              : Colors.white60,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          item['title']!,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: selected ? Colors.white : Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF2B070F), Color(0xFF121216), Color(0xFF070709)],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFFFF1744).withOpacity(0.5),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _currentGame['tag']!,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFFF1744),
                    letterSpacing: 1.1,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  _currentGame['title']!,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _currentGame['playtime']!,
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 10),
                Text(
                  'Mode: $_perfMode • Boost: ${_headshotBoostActive ? "ON" : "OFF"}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: _launchSelectedGame,
              icon: _isLaunching
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.play_arrow_rounded, size: 26),
              label: Text(
                _isLaunching ? 'Opening...' : 'Launch Free Fire MAX',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF1744),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Triggers & Headshot Boost',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Listener(
                  onPointerDown: (_) => _startHoldGlooTrigger(),
                  onPointerUp: (_) => _stopHoldGlooTrigger(),
                  onPointerCancel: (_) => _stopHoldGlooTrigger(),
                  child: Container(
                    height: 56,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: _isHoldingGlooTrigger
                          ? const Color(0xFFFF1744)
                          : const Color(0xFF1A090D),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: const Color(0xFFFF1744),
                        width: _isHoldingGlooTrigger ? 2.5 : 1.3,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'HOLD: GLOO TRIGGER',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          _isHoldingGlooTrigger
                              ? 'ACTIVE ($_glooTriggerCount)'
                              : 'Daba kar rakhein ($_glooTriggerCount)',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SizedBox(
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: _toggleHeadshotBoost,
                    icon: Icon(
                      _headshotBoostActive ? Icons.bolt : Icons.bolt_outlined,
                    ),
                    label: Text(
                      _headshotBoostActive ? 'Boost: ON' : 'Headshot Boost',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
  
