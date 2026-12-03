import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const FaisalGameSpaceApp());
}

class FaisalGameSpaceApp extends StatelessWidget {
  const FaisalGameSpaceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Faisal Pro Game Space',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0E17),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00E5FF),
          secondary: Color(0xFF7C4DFF),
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
        MaterialPageRoute(builder: (_) => const GameSpaceHubScreen()),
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
              color: const Color(0xFF131B2E),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFF00E5FF).withOpacity(0.45),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.sports_esports,
                  size: 56,
                  color: Color(0xFF00E5FF),
                ),
                const SizedBox(height: 12),
                const Text(
                  'FAISAL PRO GAME SPACE',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Access key enter karke PS-style hub kholein',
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
                    fillColor: const Color(0xFF0A0E17),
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
                      color: Colors.redAccent,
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
                      backgroundColor: const Color(0xFF00E5FF),
                      foregroundColor: Colors.black,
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

class GameSpaceHubScreen extends StatefulWidget {
  const GameSpaceHubScreen({super.key});

  @override
  State<GameSpaceHubScreen> createState() => _GameSpaceHubScreenState();
}

class _GameSpaceHubScreenState extends State<GameSpaceHubScreen> {
  final List<Map<String, dynamic>> _gameHub = const [
    {
      'title': 'Free Fire MAX',
      'mode': 'PS-Style Hub • Ready',
      'tag': 'BATTLE ROYALE',
    },
    {
      'title': 'Clash Squad Arena',
      'mode': 'Warmup & Reflex Drill',
      'tag': '4V4 PRACTICE',
    },
    {
      'title': 'Training Ground',
      'mode': 'Gloo & Drag Timing',
      'tag': 'DRILL ZONE',
    },
  ];

  String _selectedGame = 'Free Fire MAX';
  String _activeTrigger = 'Koi trigger active nahi hai';
  String _drillNote =
      'Neeche Gloo Trigger ya Fire + Drag Trigger dabakar practice timer start karein.';
  int _secondsLeft = 0;
  Timer? _timer;

  void _startTriggerDrill({
    required String triggerName,
    required String note,
    required int durationSeconds,
  }) {
    _timer?.cancel();
    setState(() {
      _activeTrigger = triggerName;
      _drillNote = note;
      _secondsLeft = durationSeconds;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft <= 1) {
        timer.cancel();
        setState(() {
          _secondsLeft = 0;
          _drillNote = '$triggerName drill complete! Dobara start kar sakte hain.';
        });
      } else {
        setState(() {
          _secondsLeft--;
        });
      }
    });
  }

  void _voiceOpenHint() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Voice launch ready for $_selectedGame (selected hub card).'),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0E1525),
        title: const Row(
          children: [
            Icon(Icons.videogame_asset, color: Color(0xFF00E5FF)),
            SizedBox(width: 10),
            Text('PS Game Space'),
          ],
        ),
        actions: [
          IconButton(
            onPressed: _voiceOpenHint,
            tooltip: 'Voice Open',
            icon: const Icon(Icons.mic, color: Color(0xFF00E5FF)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1A2540), Color(0xFF111827)],
              ),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: const Color(0xFF7C4DFF).withOpacity(0.5),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'PLAYSTATION STYLE HUB',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF00E5FF),
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.1,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Selected: $_selectedGame',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Card chunein ya mic icon se quick open status check karein.',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Game Hub Cards',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 132,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _gameHub.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final item = _gameHub[index];
                final isSelected = item['title'] == _selectedGame;
                return GestureDetector(
                  onTap: () => setState(() => _selectedGame = item['title']!),
                  child: Container(
                    width: 210,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF1A2B4C)
                          : const Color(0xFF131B2E),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isSelected ? const Color(0xFF00E5FF) : Colors.white12,
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          item['tag']!,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF00E5FF),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          item['title']!,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          item['mode']!,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Action Triggers (Manual Drill Mode)',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _startTriggerDrill(
                    triggerName: 'Gloo Trigger',
                    note: 'Smooth crouch + gloo placement rhythm par focus rakhein.',
                    durationSeconds: 30,
                  ),
                  icon: const Icon(Icons.shield),
                  label: const Text('Gloo Trigger'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00E5FF),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _startTriggerDrill(
                    triggerName: 'Fire + Drag Trigger',
                    note:
                        'Steady cross-hair placement aur controlled upward drag practice karein.',
                    durationSeconds: 30,
                  ),
                  icon: const Icon(Icons.gps_fixed),
                  label: const Text('Fire + Drag Trigger'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7C4DFF),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF131B2E),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _activeTrigger,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF00E5FF),
                      ),
                    ),
                    Text(
                      '${_secondsLeft}s',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  _drillNote,
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
