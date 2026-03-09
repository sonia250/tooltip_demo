import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tooltip Widget Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const TooltipDemoPage(),
    );
  }
}

class TooltipDemoPage extends StatefulWidget {
  const TooltipDemoPage({super.key});

  @override
  State<TooltipDemoPage> createState() => _TooltipDemoPageState();
}

class _TooltipDemoPageState extends State<TooltipDemoPage> {
  // ── tracks which section is expanded ──
  int _selectedSection = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A1A),
        title: const Text(
          'Tooltip Widget',
          style: TextStyle(
            color: Color(0xFFF0E040),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          // ─────────────────────────────────────
          // SECTION 1: WHAT IS A TOOLTIP?
          // ─────────────────────────────────────
          _SectionCard(
            number: '01',
            title: 'What is a Tooltip?',
            isSelected: _selectedSection == 0,
            onTap: () => setState(() => _selectedSection = 0),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'A Tooltip is a Flutter widget that shows a short '
                  'message when the user long-presses (mobile) or '
                  'hovers (desktop/web) over a widget.',
                  style: TextStyle(color: Color(0xFFAAAAAA), fontSize: 14, height: 1.6),
                ),
                SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _Tag('trigger: long-press'),
                    _Tag('trigger: hover'),
                    _Tag('non-blocking'),
                    _Tag('built into Flutter'),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // ─────────────────────────────────────
          // SECTION 2: BASIC TOOLTIP
          // ─────────────────────────────────────
          _SectionCard(
            number: '02',
            title: 'Basic Tooltip',
            isSelected: _selectedSection == 1,
            onTap: () => setState(() => _selectedSection == 1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Wrap ANY widget with Tooltip() and give it a message. '
                  'Long-press the button below to see it!',
                  style: TextStyle(color: Color(0xFFAAAAAA), fontSize: 14, height: 1.6),
                ),
                const SizedBox(height: 20),

                // ── LIVE DEMO ──
                const _DemoLabel('▶ LIVE DEMO — long-press the button'),
                const SizedBox(height: 12),
                Center(
                  child: Tooltip(
                    // ── The tooltip message ──
                    message: 'I am a Tooltip! 👋',
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1A1A1A),
                        foregroundColor: const Color(0xFFF0E040),
                        side: const BorderSide(color: Color(0xFF2E2E2E)),
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                      ),
                      child: const Text('Long-press me!'),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
                // ── CODE BLOCK ──
                const _CodeBlock('''
// ── STEP 1: Wrap your widget with Tooltip ──
Tooltip(
  message: 'I am a Tooltip! 👋',  // the text shown
  child: ElevatedButton(
    onPressed: () {},
    child: Text('Long-press me!'),
  ),
)
'''),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // ─────────────────────────────────────
          // SECTION 3: STYLED TOOLTIP
          // ─────────────────────────────────────
          _SectionCard(
            number: '03',
            title: 'Styled Tooltip',
            isSelected: _selectedSection == 2,
            onTap: () => setState(() => _selectedSection = 2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'You can customize the tooltip\'s color, text style, '
                  'padding, and border radius using decoration and textStyle.',
                  style: TextStyle(color: Color(0xFFAAAAAA), fontSize: 14, height: 1.6),
                ),
                const SizedBox(height: 20),

                // ── LIVE DEMO ──
                const _DemoLabel('▶ LIVE DEMO — long-press each icon'),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Yellow styled tooltip
                    Tooltip(
                      message: 'Delete item',
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0E040),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      textStyle: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.delete, color: Color(0xFFF08080)),
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0xFF1A1A1A),
                          side: const BorderSide(color: Color(0xFF2E2E2E)),
                        ),
                      ),
                    ),
                    // Cyan styled tooltip
                    Tooltip(
                      message: 'Edit item',
                      decoration: BoxDecoration(
                        color: const Color(0xFF40E0F0),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      textStyle: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.edit, color: Color(0xFF40E0F0)),
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0xFF1A1A1A),
                          side: const BorderSide(color: Color(0xFF2E2E2E)),
                        ),
                      ),
                    ),
                    // Purple styled tooltip
                    Tooltip(
                      message: 'Share item',
                      decoration: BoxDecoration(
                        color: const Color(0xFFD080F0),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      textStyle: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.share, color: Color(0xFFD080F0)),
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0xFF1A1A1A),
                          side: const BorderSide(color: Color(0xFF2E2E2E)),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),
                // ── CODE BLOCK ──
                const _CodeBlock('''
Tooltip(
  message: 'Delete item',

  // ── customize the tooltip box ──
  decoration: BoxDecoration(
    color: Color(0xFFF0E040),       // background color
    borderRadius: BorderRadius.circular(6),
  ),

  // ── customize the text inside ──
  textStyle: TextStyle(
    color: Colors.black,
    fontWeight: FontWeight.bold,
    fontSize: 13,
  ),

  child: IconButton(
    icon: Icon(Icons.delete),
    onPressed: () {},
  ),
)
'''),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // ─────────────────────────────────────
          // SECTION 4: TOOLTIP PROPERTIES
          // ─────────────────────────────────────
          _SectionCard(
            number: '04',
            title: 'Key Tooltip Properties',
            isSelected: _selectedSection == 3,
            onTap: () => setState(() => _selectedSection = 3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _CodeBlock('''
Tooltip(
  message: 'Hello!',          // text shown in tooltip

  preferBelow: false,         // show ABOVE the widget
                              // (default: true = below)

  waitDuration: Duration(     // delay before showing
    milliseconds: 500,
  ),

  showDuration: Duration(     // how long it stays visible
    seconds: 2,
  ),

  padding: EdgeInsets.all(12), // space inside the tooltip

  decoration: BoxDecoration(  // custom background & shape
    color: Colors.black,
    borderRadius: BorderRadius.circular(8),
  ),

  textStyle: TextStyle(       // custom text styling
    color: Colors.white,
    fontSize: 14,
  ),

  child: YourWidget(),        // the widget being explained
)
'''),

                const SizedBox(height: 16),

                // ── LIVE DEMO: preferBelow ──
                const _DemoLabel('▶ preferBelow: false — tooltip appears ABOVE'),
                const SizedBox(height: 12),
                Center(
                  child: Tooltip(
                    message: 'I appear above! ☝️',
                    preferBelow: false,
                    decoration: BoxDecoration(
                      color: const Color(0xFF40E0F0),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    textStyle: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1A1A1A),
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Color(0xFF40E0F0)),
                      ),
                      child: const Text('Long-press me!'),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // ─────────────────────────────────────
          // SECTION 5: SUMMARY
          // ─────────────────────────────────────
          _SectionCard(
            number: '05',
            title: 'Summary',
            isSelected: _selectedSection == 4,
            onTap: () => setState(() => _selectedSection = 4),
            child: const Column(
              children: [
                _SummaryRow('Widget', 'Tooltip()'),
                _SummaryRow('Trigger (mobile)', 'Long-press'),
                _SummaryRow('Trigger (desktop)', 'Hover'),
                _SummaryRow('Required property', 'message: String'),
                _SummaryRow('Position', 'preferBelow: true/false'),
                _SummaryRow('Styling', 'decoration + textStyle'),
                _SummaryRow('Built-in to Flutter?', '✅ Yes — no packages needed'),
              ],
            ),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════
// REUSABLE WIDGETS
// ══════════════════════════════════════════

class _SectionCard extends StatelessWidget {
  final String number;
  final String title;
  final Widget child;
  final bool isSelected;
  final VoidCallback onTap;

  const _SectionCard({
    required this.number,
    required this.title,
    required this.child,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        border: Border.all(
          color: isSelected ? const Color(0xFFF0E040) : const Color(0xFF2E2E2E),
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              color: Color(0xFF111111),
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0E040),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    number,
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      fontFamily: 'monospace',
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
          // Body
          Padding(
            padding: const EdgeInsets.all(16),
            child: child,
          ),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final String label;
  const _Tag(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF222222),
        border: Border.all(color: const Color(0xFF2E2E2E)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF888888),
          fontSize: 11,
          fontFamily: 'monospace',
        ),
      ),
    );
  }
}

class _DemoLabel extends StatelessWidget {
  final String text;
  const _DemoLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFF888888),
        fontSize: 11,
        fontFamily: 'monospace',
        letterSpacing: 1,
      ),
    );
  }
}

class _CodeBlock extends StatelessWidget {
  final String code;
  const _CodeBlock(this.code);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        border: Border.all(color: const Color(0xFF2E2E2E)),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        code,
        style: const TextStyle(
          color: Color(0xFFCCCCCC),
          fontSize: 12,
          fontFamily: 'monospace',
          height: 1.7,
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  const _SummaryRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFF888888),
                fontSize: 12,
                fontFamily: 'monospace',
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: const TextStyle(
                color: Color(0xFFF0E040),
                fontSize: 12,
                fontFamily: 'monospace',
              ),
            ),
          ),
        ],
      ),
    );
  }
}