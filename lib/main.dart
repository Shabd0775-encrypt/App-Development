import 'package:flutter/material.dart';
import 'package:tipping_app/widgets/person_counter.dart';
import 'package:tipping_app/widgets/tip_slider.dart'; 
import 'package:tipping_app/widgets/billAmountfilled.dart';
import 'package:tipping_app/widgets/Total_per_person.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Service Charge but voluntarily',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 171, 64, 201),
        ),
        useMaterial3: true,
      ),
      home: const Utip(),
    );
  }
}

class Utip extends StatefulWidget {
  const Utip({super.key});

  @override
  State<Utip> createState() => _UtipState();
}

class _UtipState extends State<Utip> {
  int _personCount = 1;
  double _tipPercent = 0.0;
  double _billTotal =0.0;

  double totalPerPerson() {
    double totalTip = _billTotal * _tipPercent;
    double totalAmount = _billTotal + totalTip;
    return totalAmount / _personCount;
  }

  double totalTip() {
    return _billTotal * _tipPercent;
  }


  void increment() {
    setState(() {
      _personCount++;
    });
  }

  void decrement() {
    setState(() {
      if (_personCount > 1) {
        _personCount--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    double total = totalPerPerson();

    final style = theme.textTheme.titleMedium!.copyWith(
      color: theme.colorScheme.onPrimary,
      fontWeight: FontWeight.bold,
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Service Charge but voluntarily  ')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TotalPerPerson(theme: theme),
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Column(
              children: [
                Text('Total per Person', style: style),
                Text(
                  "\$${total.toStringAsFixed(2)}",
                  style: style.copyWith(
                    color: theme.colorScheme.onPrimary,
                    fontSize: theme.textTheme.displaySmall?.fontSize,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: theme.colorScheme.primary, width: 2),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  BillAmountField(
                    billAmount: _billTotal.toString() ,
                    onChanged:(value) {
                      setState(() {
                        _billTotal = double.tryParse(value) ?? 0.0;
                      });
                    }
                  ),
                  // SPLIT BILL AREA
                  Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Split', style: theme.textTheme.titleMedium),
                      PersonCounter(
                        theme: theme,
                        personCount: _personCount,
                        onIncrement: increment,
                        onDecrement: decrement,
                      ),
                    ],
                  ),
                  // TIP AREA
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Tip', style: theme.textTheme.titleMedium),
                      Text("\$${(_billTotal * _tipPercent).toStringAsFixed(2)}", style: theme.textTheme.titleMedium),
                    ],
                  ),
                  // Slider text
                  Text(
                    '${(_tipPercent * 100).round()}%',
                    style: theme.textTheme.titleMedium,
                  ),
                  Slider_widget(tipPercent: _tipPercent, onChanged: (double value) {
                    setState(() {
                      _tipPercent = value;
                    });
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}






