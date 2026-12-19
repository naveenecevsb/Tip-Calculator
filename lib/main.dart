import 'package:flutter/material.dart';

void main() => runApp(const TipApp());

/// Root of the app: theme and the single screen.
class TipApp extends StatelessWidget {
  const TipApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tip Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const TipPage(),
    );
  }
}

/// Pure calculation logic, kept separate from the UI so it is easy to test.
class TipCalculator {
  const TipCalculator({
    required this.bill,
    required this.tipPercent,
    required this.people,
  });

  final double bill;
  final double tipPercent;
  final int people;

  /// Never divide by zero: anything below 1 person counts as 1.
  int get safePeople => people < 1 ? 1 : people;

  double get tip => bill * tipPercent / 100;
  double get total => bill + tip;
  double get tipPerPerson => tip / safePeople;
  double get perPerson => total / safePeople;
}

/// The calculator screen. It is stateful because the numbers change.
class TipPage extends StatefulWidget {
  const TipPage({super.key});

  @override
  State<TipPage> createState() => _TipPageState();
}

class _TipPageState extends State<TipPage> {
  double bill = 0;
  double tipPercent = 10;
  int people = 1;

  // A getter keeps the results in sync with the state automatically.
  TipCalculator get calc => TipCalculator(
        bill: bill,
        tipPercent: tipPercent,
        people: people,
      );

  void _onBillChanged(String value) {
    final parsed = double.tryParse(value.trim());
    setState(() {
      // Empty, invalid or negative input is treated as 0, so nothing crashes.
      bill = (parsed == null || parsed < 0) ? 0 : parsed;
    });
  }

  void _onTipChanged(double value) {
    setState(() => tipPercent = value);
  }

  void _addPerson() {
    setState(() => people++);
  }

  void _removePerson() {
    if (people > 1) {
      setState(() => people--);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final result = calc;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tip Calculator'),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // ---------- Input card ----------
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextField(
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: const InputDecoration(
                              labelText: 'Bill amount',
                              prefixText: '\u20B9 ',
                              border: OutlineInputBorder(),
                            ),
                            onChanged: _onBillChanged,
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'Tip: ${tipPercent.round()}%',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Slider(
                            value: tipPercent,
                            min: 0,
                            max: 30,
                            divisions: 30,
                            label: '${tipPercent.round()}%',
                            onChanged: _onTipChanged,
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Split between',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Row(
                                children: [
                                  IconButton.filledTonal(
                                    icon: const Icon(Icons.remove),
                                    // Disabled when only 1 person is left.
                                    onPressed: people > 1 ? _removePerson : null,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                    ),
                                    child: Text(
                                      '$people',
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  IconButton.filledTonal(
                                    icon: const Icon(Icons.add),
                                    onPressed: _addPerson,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // ---------- Result card ----------
                  Card(
                    color: colors.primaryContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          ResultRow(
                            label: 'Tip (total)',
                            value: result.tip.toStringAsFixed(2),
                          ),
                          ResultRow(
                            label: 'Bill + tip',
                            value: result.total.toStringAsFixed(2),
                          ),
                          ResultRow(
                            label: 'Tip per person',
                            value: result.tipPerPerson.toStringAsFixed(2),
                          ),
                          const Divider(height: 24),
                          Text(
                            'Total per person',
                            style: TextStyle(
                              fontSize: 15,
                              color: colors.onPrimaryContainer,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '\u20B9 ${result.perPerson.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.bold,
                              color: colors.onPrimaryContainer,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Reusable row: a label on the left and a value on the right.
class ResultRow extends StatelessWidget {
  const ResultRow({
    super.key,
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 15)),
          Text(
            value,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
