import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/utils/weather_code_mapper.dart';
import '../../domain/entities/daily_forecast.dart';

class ForecastCard extends StatelessWidget {
  const ForecastCard({
    super.key,
    required this.item,
  });

  final DailyForecast item;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 132,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            DateFormat('EEE').format(item.date),
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 10),
          Icon(
            WeatherCodeMapper.icon(item.weatherCode),
            color: Theme.of(context).colorScheme.primary,
            size: 26,
          ),
          const SizedBox(height: 10),
          Text(
            '${item.maxTemperature.toStringAsFixed(0)}° / ${item.minTemperature.toStringAsFixed(0)}°',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            WeatherCodeMapper.label(item.weatherCode),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey.shade600,
                ),
          ),
        ],
      ),
    );
  }
}
