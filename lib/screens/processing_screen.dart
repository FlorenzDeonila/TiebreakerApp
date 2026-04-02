import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tiebreakerapp/services/decision_service.dart';
import 'package:tiebreakerapp/screens/results_screen.dart';

class ProcessingScreen extends StatefulWidget {

  final String decision;
  const ProcessingScreen({required this.decision, super.key});

  @override
  State<ProcessingScreen> createState() => _ProcessingScreenState();

}

class _ProcessingScreenState extends State<ProcessingScreen> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback ((_) async {
      final ds = Provider.of<DecisionService>(context, listen: false);

      await ds.analyzeDecision(widget.decision);

      if (mounted && ds.errorMessage == null) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const ResultsScreen()));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFFF5F5F5), // Light gray background
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.black), // Black loading spinner
              strokeWidth: 3,
            ),
          ],
        ),
      ),
    );
  }
}