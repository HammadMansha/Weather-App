import 'package:flutter/material.dart';

import '../../domain/entities/daily_forecast.dart';
import 'forecast_card.dart';

class WeatherForecastSection extends StatelessWidget {
  const WeatherForecastSection({
    super.key,
    required this.forecast,
  });

  final List<DailyForecast> forecast;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          '5 Day Forecast',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 170,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (BuildContext context, int index) {
              return ForecastCard(item: forecast[index]);
            },
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemCount: forecast.length,
          ),
        ),
      ],
    );
  }
}
