import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const SensiProApp());
}

class SensiProApp extends StatelessWidget {
  const SensiProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sensi Pro FF',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0E1117),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFF4655),
          secondary: Color(0xFF00E5FF),
        ),
      ),
      home: const SensitivityHomePage(),
    );
  }
}

class SensitivityHomePage extends StatefulWidget {
  const SensitivityHomePage({super.key});

  @override
  State<SensitivityHomePage> createState() => _SensitivityHomePageState();
}

class _SensitivityHomePageState extends State<SensitivityHomePage> {
  String selectedPreset = 'One Tap / Headshot';

  double general = 185;
  double redDot = 175;
  double scope2x = 165;
  double scope4x = 155;
  double sniperScope = 110;
  double freeLook = 140;

  void applyPreset(String preset) {
    setState(() {
      selectedPreset = preset;
      if (preset == 'One Tap / Headshot') {
        general = 192;
        redDot = 182;
        scope2x = 170;
        scope4x = 160;
        sniperScope = 115;
        freeLook = 145;
      } else if (preset == 'Balanced / Ranked') {
        general = 175;
        redDot = 165;
        scope2x = 155;
        scope4x = 145;
        sniperScope = 105;
        freeLook = 135;
      } else {
        general = 200;
        redDot = 195;
        scope2x = 185;
        scope4x = 175;
        sniperScope = 130;
        freeLook = 160;
      }
    });
  }

  void copySettings() {
    final text = '''
Free Fire Sensitivity ($selectedPreset):
- General: ${general.round()}
- Red Dot: ${redDot.round()}
- 2x Scope: ${scope2x.round()}
- 4x Scope: ${scope4x.round()}
- Sniper Scope: ${sniperScope.round()}
- Free Look: ${freeLook.round()}
''';
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم نسخ إعدادات الحساسية!')),
    );
  }

  Widget buildSlider(String label, double value, ValueChanged<double> onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF161B22),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
              Text(
                value.round().toString(),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFFF4655),
                ),
              ),
            ],
          ),
          Slider(
            value: value,
            min: 0,
            max: 200,
            divisions: 200,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final presets = ['One Tap / Headshot', 'Balanced / Ranked', 'Fast Drag'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('SENSI PRO - FREE FIRE'),
        centerTitle: true,
        backgroundColor: const Color(0xFF161B22),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'اختر نمط اللعب:',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: presets.map((p) {
              final active = selectedPreset == p;
              return ChoiceChip(
                label: Text(p),
                selected: active,
                onSelected: (_) => applyPreset(p),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          buildSlider('General (العامة)', general, (v) => setState(() => general = v)),
          buildSlider('Red Dot (النقطة الحمراء)', redDot, (v) => setState(() => redDot = v)),
          buildSlider('2x Scope (منظار 2x)', scope2x, (v) => setState(() => scope2x = v)),
          buildSlider('4x Scope (منظار 4x)', scope4x, (v) => setState(() => scope4x = v)),
          buildSlider('Sniper Scope (القناص)', sniperScope, (v) => setState(() => sniperScope = v)),
          buildSlider('Free Look (النظر الحر)', freeLook, (v) => setState(() => freeLook = v)),
          const SizedBox(height: 8),
          ElevatedButton.icon(
            onPressed: copySettings,
            icon: const Icon(Icons.copy),
            label: const Text('نسخ الإعدادات'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              backgroundColor: const Color(0xFFFF4655),
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
