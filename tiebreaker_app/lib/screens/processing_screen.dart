import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/decision_service.dart';
import 'results_screen.dart';

class ProcessingScreen extends StatefulWidget {
  final String decision;

  const ProcessingScreen({super.key, required this.decision});

  @override
  State<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends State<ProcessingScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final ds = Provider.of<DecisionService>(context, listen: false);

      await ds.analyzeDecision(widget.decision);

      if (mounted) {
        if (ds.currentResult != null) {
          Navigator.pushReplacement(
              context, MaterialPageRoute(builder: (_) => const ResultsScreen()));
        } else {
          // Handle error case, e.g., go back or show a message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(ds.errorMessage ?? 'Analysis failed')),
          );
          Navigator.pop(context);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Analyzing your decision...'),
          ],
        ),
      ),
    );
  }
}
