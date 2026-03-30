import 'package:flutter/foundation.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/decisions_result.dart';

class DecisionService extends ChangeNotifier {
  DecisionsResult? currentResult;
  bool isLoading = false;
  String? errorMessage;

  final String _apiKey = "";

  Future<void> analyzeDecision(String decisionPrompt) async {
    isLoading = true;
    errorMessage = null;
    currentResult = null; // Reset previous result
    notifyListeners();

    try {
      final model = GenerativeModel(model: 'gemini-2.5-flash', apiKey: _apiKey);
      final prompt = '''
    You are an expert decision-maker assistant. The user is trying to make a decision "$decisionPrompt".
    Please provide exactly 3 sections. Use exactly these headers:
    
    SECTION 1: PROS AND CONS
    (Detailed list)

    SECTION 2: COMPARISON TABLE
    (Markdown table)

    SECTION 3: SWOT ANALYSIS
    (Detailed SWOT)

    Ensure the markdown is well-formatted. Do not include extra text outside of these sections.
    ''';

      final response = await model.generateContent([Content.text(prompt)]);
      final text = response.text ?? '';
      
      if (text.isEmpty) {
        throw Exception('Empty response from AI');
      }

      currentResult = _parseResponse(text, decisionPrompt);
    } catch (e) {
      errorMessage = 'Error: $e';
      print('DecisionService Error: $e'); // Helpful for debugging in console
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  DecisionsResult _parseResponse(String text, String decision) {
    final prosPart = _extractSection(text, 'SECTION 1: PROS AND CONS', 'SECTION 2:');
    final tablePart = _extractSection(text, 'SECTION 2: COMPARISON TABLE', 'SECTION 3:');
    final swotPart = _extractSection(text, 'SECTION 3: SWOT ANALYSIS', null);

    return DecisionsResult(
      decisions: decision,
      prosAndCons: prosPart.isNotEmpty ? prosPart : "No pros/cons provided.",
      comparisonTable: tablePart.isNotEmpty ? tablePart : "No comparison table provided.",
      swotAnalysis: swotPart.isNotEmpty ? swotPart : "No SWOT analysis provided.",
    );
  }

  String _extractSection(String text, String startHeader, String? nextHeader) {
    int start = text.indexOf(startHeader);
    if (start == -1) return "";
    start += startHeader.length;
    
    int end = nextHeader != null ? text.indexOf(nextHeader, start) : text.length;
    if (end == -1) end = text.length;
    
    return text.substring(start, end).trim();
  }
}
