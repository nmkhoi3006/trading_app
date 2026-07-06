import 'package:flutter/material.dart';
import 'package:tradding_app/core/constants/app_colors.dart';
import 'package:tradding_app/core/constants/app_radius.dart';
import 'package:tradding_app/core/constants/app_spacing.dart';
import 'package:tradding_app/models/stock_quote.dart';

class MarketTab extends StatefulWidget {
  const MarketTab({super.key});

  @override
  State<MarketTab> createState() => _MarketTabState();
}

class _MarketTabState extends State<MarketTab> {
  final TextEditingController _searchController = TextEditingController();

  static const List<StockQuote> _quotes = [
    StockQuote(
      symbol: 'AAPL',
      companyName: 'Apple Inc.',
      price: 214.75,
      changePercent: 1.24,
      volume: 58900000,
    ),
    StockQuote(
      symbol: 'MSFT',
      companyName: 'Microsoft Corp.',
      price: 497.45,
      changePercent: 0.86,
      volume: 23600000,
    ),
    StockQuote(
      symbol: 'NVDA',
      companyName: 'NVIDIA Corp.',
      price: 154.31,
      changePercent: -2.18,
      volume: 192400000,
    ),
    StockQuote(
      symbol: 'TSLA',
      companyName: 'Tesla Inc.',
      price: 316.90,
      changePercent: -0.72,
      volume: 108200000,
    ),
    StockQuote(
      symbol: 'VIC',
      companyName: 'Vingroup JSC',
      price: 92.30,
      changePercent: 3.11,
      volume: 12400000,
    ),
  ];

  List<StockQuote> get _filteredQuotes {
    final keyword = _searchController.text.trim().toLowerCase();
    if (keyword.isEmpty) {
      return _quotes;
    }

    return _quotes.where((quote) {
      return quote.symbol.toLowerCase().contains(keyword) ||
          quote.companyName.toLowerCase().contains(keyword);
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final quotes = _filteredQuotes;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Market',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Track stocks before placing an order.',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
              ),
              const SizedBox(height: AppSpacing.lg),
              TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search symbol or company',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: AppColors.bgInputField,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Expanded(
                child: quotes.isEmpty
                    ? const Center(child: Text('No stocks found'))
                    : ListView.separated(
                        itemCount: quotes.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: AppSpacing.sm),
                        itemBuilder: (context, index) {
                          return _StockQuoteTile(quote: quotes[index]);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StockQuoteTile extends StatelessWidget {
  const _StockQuoteTile({required this.quote});

  final StockQuote quote;

  @override
  Widget build(BuildContext context) {
    final changeColor = quote.isUp ? AppColors.success : AppColors.error;
    final changePrefix = quote.isUp ? '+' : '';

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: AppColors.stroke),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  quote.symbol,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  quote.companyName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '\$${quote.price.toStringAsFixed(2)}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                '$changePrefix${quote.changePercent.toStringAsFixed(2)}%',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: changeColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                '${_formatVolume(quote.volume)} vol',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppColors.textHint),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatVolume(int volume) {
    if (volume >= 1000000) {
      return '${(volume / 1000000).toStringAsFixed(1)}M';
    }
    if (volume >= 1000) {
      return '${(volume / 1000).toStringAsFixed(1)}K';
    }
    return volume.toString();
  }
}
