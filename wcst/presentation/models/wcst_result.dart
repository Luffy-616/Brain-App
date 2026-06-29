class WCSTResult {
  final bool correct;
  final bool perseverativeError;
  final int reactionTime;
  final String currentRule;   
  WCSTResult({
    required this.correct,
    required this.perseverativeError,
    required this.reactionTime,
    required this.currentRule, 
  });
}