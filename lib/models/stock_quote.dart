class StockQuote {
  const StockQuote({
    required this.symbol,
    required this.companyName,
    required this.price,
    required this.changePercent,
    required this.volume,
  });

  final String symbol;
  final String companyName;
  final double price;
  final double changePercent;
  final int volume;

  bool get isUp => changePercent >= 0;
}
