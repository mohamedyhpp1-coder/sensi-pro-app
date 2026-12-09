import 'dart:math';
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
      title: 'Sensi Pro FF',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0B132B),
        primaryColor: const Color(0xFF00E676),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00E676),
          secondary: Color(0xFF3A86FF),
          surface: Color(0xFF1C2541),
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B132B),
        title: const Text(
          'SENSI PRO TOOL',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.1),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildMenuCard(
              context,
              title: 'Sensitivity Settings',
              subtitle: 'Dynamic 0–200 sensitivity calculator',
              icon: Icons.tune,
              accent: const Color(0xFF00E676),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const DeviceTypeScreen()),
                );
              },
            ),
            const SizedBox(height: 14),
            _buildMenuCard(
              context,
              title: 'Headshot Settings',
              subtitle: 'Drag & aim precision configurations',
              icon: Icons.gps_fixed,
              accent: const Color(0xFF00E676),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const InfoScreen(
                      title: 'Headshot Settings',
                      points: [
                        'Keep your thumb clean and dry before drag shots.',
                        'Start drag slightly below chest level and pull smoothly upward.',
                        'Test values in Training Ground and adjust by ±5 to ±10.',
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 14),
            _buildMenuCard(
              context,
              title: 'Fire Button Size',
              subtitle: 'Optimal button size tips by screen size',
              icon: Icons.radio_button_checked,
              accent: const Color(0xFF00E676),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const InfoScreen(
                      title: 'Fire Button Size',
                      points: [
                        'Smaller screens / one-tap style: around 38%–48%.',
                        'Balanced close & mid-range drag: around 48%–58%.',
                        'Heavy rush / fast swipe play: around 58%–68%.',
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 14),
            _buildMenuCard(
              context,
              title: 'Pro Tips',
              subtitle: 'Consistency & control habits',
              icon: Icons.bolt,
              accent: const Color(0xFF00E676),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const InfoScreen(
                      title: 'Pro Tips',
                      points: [
                        'Avoid changing sensitivity every match; give new values time.',
                        'Match scope sensitivity (2x / 4x / Sniper) to your comfort.',
                        'Close device background apps before long sessions.',
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color accent,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFF1C2541),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: accent.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: accent, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 13, color: Colors.white70),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white54),
          ],
        ),
      ),
    );
  }
}

class DeviceTypeScreen extends StatelessWidget {
  const DeviceTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B132B),
        title: const Text('Select Device Type'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _DeviceButton(
              label: 'Mobile Phone',
              icon: Icons.smartphone,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const BrandAndStyleScreen(deviceType: 'Mobile'),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            _DeviceButton(
              label: 'PC / Emulator',
              icon: Icons.computer,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const BrandAndStyleScreen(deviceType: 'PC / Emulator'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DeviceButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _DeviceButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
        decoration: BoxDecoration(
          color: const Color(0xFF1C2541),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFF00E676).withOpacity(0.45)),
        ),
        child: Column(
          children: [
            Icon(icon, size: 46, color: const Color(0xFF00E676)),
            const SizedBox(height: 12),
            Text(
              label,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class BrandAndStyleScreen extends StatefulWidget {
  final String deviceType;
  const BrandAndStyleScreen({super.key, required this.deviceType});

  @override
  State<BrandAndStyleScreen> createState() => _BrandAndStyleScreenState();
}

class _BrandAndStyleScreenState extends State<BrandAndStyleScreen> {
  final List<String> _brands = [
    'Samsung',
    'Xiaomi',
    'Oppo',
    'Realme',
    'iPhone',
    'Huawei',
    'Poco',
    'Infinix',
  ];

  String _query = '';
  String _selectedBrand = 'Samsung';
  String _dragStyle = 'Fast Drag';
  String _rangeStyle = 'Mid Range';

  @override
  Widget build(BuildContext context) {
    final filtered = _brands
        .where((b) => b.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B132B),
        title: Text('${widget.deviceType} Setup'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            onChanged: (val) => setState(() => _query = val),
            decoration: InputDecoration(
              hintText: 'Search brand...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: const Color(0xFF1C2541),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 14),
          const Text('Drag Style', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: ['Fast Drag', 'Smooth Drag', 'Balanced'].map((style) {
              final active = _dragStyle == style;
              return ChoiceChip(
                label: Text(style),
                selected: active,
                selectedColor: const Color(0xFF00E676),
                labelStyle: TextStyle(
                  color: active ? Colors.black : Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                onSelected: (_) => setState(() => _dragStyle = style),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          const Text('Combat Range', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: ['Close Range', 'Mid Range', 'Long Range'].map((rng) {
              final active = _rangeStyle == rng;
              return ChoiceChip(
                label: Text(rng),
                selected: active,
                selectedColor: const Color(0xFF00E676),
                labelStyle: TextStyle(
                  color: active ? Colors.black : Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                onSelected: (_) => setState(() => _rangeStyle = rng),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          const Text('Choose Brand', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...filtered.map((brand) {
            final isSelected = _selectedBrand == brand;
            return Card(
              color: isSelected
                  ? const Color(0xFF00E676).withOpacity(0.18)
                  : const Color(0xFF1C2541),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color: isSelected ? const Color(0xFF00E676) : Colors.transparent,
                ),
              ),
              child: ListTile(
                title: Text(brand, style: const TextStyle(fontWeight: FontWeight.w600)),
                trailing: isSelected
                    ? const Icon(Icons.check_circle, color: Color(0xFF00E676))
                    : const Icon(Icons.chevron_right),
                onTap: () => setState(() => _selectedBrand = brand),
              ),
            );
          }),
          const SizedBox(height: 18),
          SizedBox(
            height: 52,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00E676),
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SensitivityResultScreen(
                      deviceType: widget.deviceType,
                      brand: _selectedBrand,
                      dragStyle: _dragStyle,
                      rangeStyle: _rangeStyle,
                    ),
                  ),
                );
              },
              child: const Text(
                'Generate Sensitivity (0–200)',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SensitivityResultScreen extends StatefulWidget {
  final String deviceType;
  final String brand;
  final String dragStyle;
  final String rangeStyle;

  const SensitivityResultScreen({
    super.key,
    required this.deviceType,
    required this.brand,
    required this.dragStyle,
    required this.rangeStyle,
  });

  @override
  State<SensitivityResultScreen> createState() => _SensitivityResultScreenState();
}

class _SensitivityResultScreenState extends State<SensitivityResultScreen> {
  final Random _rng = Random();
  int _seedOffset = 0;

  late double generalVal;
  late double redDotVal;
  late double scope2xVal;
  late double scope4xVal;
  late double sniperVal;
  late double freeLookVal;
  late double fireBtnVal;

  @override
  void initState() {
    super.initState();
    _calculateDynamicValues();
  }

  double _clamp200(double v) => v.clamp(0.0, 200.0).roundToDouble();

  void _calculateDynamicValues() {
    int hash = '${widget.deviceType}|${widget.brand}|${widget.dragStyle}|${widget.rangeStyle}|$_seedOffset'
        .codeUnits
        .fold(0, (a, b) => (a * 31 + b) & 0x7fffffff);

    final localRand = Random(hash ^ _rng.nextInt(999999));

    double base = widget.deviceType == 'Mobile' ? 128.0 : 96.0;
    if (widget.dragStyle == 'Fast Drag') base += 18;
    if (widget.dragStyle == 'Smooth Drag') base += 8;
    if (widget.rangeStyle == 'Close Range') base += 10;
    if (widget.rangeStyle == 'Long Range') base -= 8;

    double jitter() => (localRand.nextInt(25) - 12).toDouble();

    generalVal = _clamp200(base + jitter());
    redDotVal = _clamp200(base - 6 + jitter());
    scope2xVal = _clamp200(base - 14 + jitter());
    scope4xVal = _clamp200(base - 22 + jitter());
    sniperVal = _clamp200(base - 36 + jitter());
    freeLookVal = _clamp200(base - 4 + jitter());
    fireBtnVal = _clamp200(
      widget.rangeStyle == 'Close Range' ? 58 + jitter() : 48 + jitter(),
    ).clamp(20.0, 100.0).roundToDouble();
  }

  void _regenerate() {
    setState(() {
      _seedOffset++;
      _calculateDynamicValues();
    });
  }

  void _copySettings() {
    final text = '''
${widget.brand} (${widget.deviceType}) - ${widget.dragStyle} | ${widget.rangeStyle}
General: ${generalVal.toInt()} / 200
Red Dot: ${redDotVal.toInt()} / 200
2x Scope: ${scope2xVal.toInt()} / 200
4x Scope: ${scope4xVal.toInt()} / 200
Sniper Scope: ${sniperVal.toInt()} / 200
Free Look: ${freeLookVal.toInt()} / 200
Fire Button Size: ${fireBtnVal.toInt()}%
'''.trim();

    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Settings copied to clipboard!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B132B),
        title: Text('${widget.brand} Sensitivity'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF1C2541),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '${widget.deviceType} • ${widget.brand} • ${widget.dragStyle} • ${widget.rangeStyle}',
              style: const TextStyle(color: Color(0xFF00E676), fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 14),
          _buildSliderCard('General (0–200)', generalVal, 0, 200, (v) => setState(() => generalVal = v)),
          _buildSliderCard('Red Dot (0–200)', redDotVal, 0, 200, (v) => setState(() => redDotVal = v)),
          _buildSliderCard('2x Scope (0–200)', scope2xVal, 0, 200, (v) => setState(() => scope2xVal = v)),
          _buildSliderCard('4x Scope (0–200)', scope4xVal, 0, 200, (v) => setState(() => scope4xVal = v)),
          _buildSliderCard('Sniper Scope (0–200)', sniperVal, 0, 200, (v) => setState(() => sniperVal = v)),
          _buildSliderCard('Free Look (0–200)', freeLookVal, 0, 200, (v) => setState(() => freeLookVal = v)),
          _buildSliderCard('Fire Button Size (%)', fireBtnVal, 20, 100, (v) => setState(() => fireBtnVal = v)),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF00E676),
                    side: const BorderSide(color: Color(0xFF00E676)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: _regenerate,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Regenerate'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00E676),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: _copySettings,
                  icon: const Icon(Icons.copy),
                  label: const Text('Copy'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSliderCard(
    String title,
    double value,
    double min,
    double max,
    ValueChanged<double> onChanged,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1C2541),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(
                value.toInt().toString(),
                style: const TextStyle(
                  color: Color(0xFF00E676),
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          Slider(
            value: value,
            min: min,
            max: max,
            activeColor: const Color(0xFF00E676),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class InfoScreen extends StatelessWidget {
  final String title;
  final List<String> points;

  const InfoScreen({super.key, required this.title, required this.points});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B132B),
        title: Text(title),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: points.length,
        itemBuilder: (context, i) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1C2541),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.check_circle_outline, color: Color(0xFF00E676)),
                const SizedBox(width: 12),
                Expanded(child: Text(points[i], style: const TextStyle(height: 1.4))),
              ],
            ),
          );
        },
      ),
    );
  }
}
