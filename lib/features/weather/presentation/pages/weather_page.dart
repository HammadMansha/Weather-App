import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../providers/weather_providers.dart';
import '../widgets/search_city_field.dart';
import '../widgets/weather_forecast_section.dart';
import '../widgets/weather_summary_card.dart';

class WeatherPage extends ConsumerStatefulWidget {
  const WeatherPage({super.key});

  @override
  ConsumerState<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends ConsumerState<WeatherPage> {
  late final TextEditingController _cityController;

  @override
  void initState() {
    super.initState();
    _cityController = TextEditingController(text: AppConstants.defaultCity);
  }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  void _search() {
    final String city = _cityController.text.trim();
    if (city.isEmpty) return;

    ref.read(selectedCityProvider.notifier).state = city;
  }

  Future<void> _refresh() async {
    ref.invalidate(weatherProvider);
    await ref.read(weatherProvider.future);
  }

  @override
  Widget build(BuildContext context) {
    final AsyncValue weatherAsync = ref.watch(weatherProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appTitle),
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: <Widget>[
            Text(
              'Riverpod + Clean Architecture + SOLID',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade700,
                  ),
            ),
            const SizedBox(height: 18),
            SearchCityField(
              controller: _cityController,
              onSearch: _search,
            ),
            const SizedBox(height: 20),
            weatherAsync.when(
              data: (weather) {
                return Column(
                  children: <Widget>[
                    WeatherSummaryCard(weather: weather),
                    const SizedBox(height: 20),
                    WeatherForecastSection(forecast: weather.forecast),
                  ],
                );
              },
              loading: () => const _LoadingView(),
              error: (error, _) => _ErrorView(
                message: error.toString(),
                onRetry: _refresh,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(top: 48),
      child: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({
    required this.message,
    required this.onRetry,
  });

  final String message;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: <Widget>[
            const Icon(
              Icons.error_outline_rounded,
              color: Colors.redAccent,
              size: 48,
            ),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: onRetry,
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
