import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/features/weather/domain/entities/region_entity.dart';
import 'package:weather_app/features/weather/domain/entities/weather_entity.dart';
import 'package:weather_app/features/weather/presentation/bloc/weather_bloc.dart';
import 'package:weather_app/features/weather/presentation/widgets/region_selector_sheet.dart';
import 'package:weather_app/features/weather/presentation/widgets/weather_info_card.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  @override
  void initState() {
    super.initState();
    context.read<WeatherBloc>().add(const WeatherLoadCurrentLocationEvent());
  }

  Future<void> _onSelectRegion(BuildContext context, WeatherState state) async {
    final region = await RegionSelectorSheet.show(
      context,
      selectedRegionName: state.selectedRegion?.name,
    );

    if (region != null && context.mounted) {
      context.read<WeatherBloc>().add(WeatherLoadByRegionEvent(region: region));
    }
  }

  Color _getBgColor(String iconCode) {
    if (iconCode.contains('01')) return const Color(0xFF4FC3F7);
    if (iconCode.contains('02') || iconCode.contains('03')) {
      return const Color(0xFF78909C);
    }
    if (iconCode.contains('04')) return const Color(0xFF546E7A);
    if (iconCode.contains('09') || iconCode.contains('10')) {
      return const Color(0xFF37474F);
    }
    if (iconCode.contains('11')) return const Color(0xFF263238);
    if (iconCode.contains('13')) return const Color(0xFFB0BEC5);
    if (iconCode.contains('50')) return const Color(0xFF90A4AE);
    return const Color(0xFF4FC3F7);
  }

  String _getWeatherEmoji(String iconCode) {
    if (iconCode.contains('01d')) return '☀️';
    if (iconCode.contains('01n')) return '🌙';
    if (iconCode.contains('02')) return '⛅';
    if (iconCode.contains('03') || iconCode.contains('04')) return '☁️';
    if (iconCode.contains('09')) return '🌧️';
    if (iconCode.contains('10')) return '🌦️';
    if (iconCode.contains('11')) return '⛈️';
    if (iconCode.contains('13')) return '❄️';
    if (iconCode.contains('50')) return '🌫️';
    return '🌤️';
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WeatherBloc, WeatherState>(
      builder: (context, state) {
        final bgColor = state.isLoaded && state.weather != null
            ? _getBgColor(state.weather!.iconCode)
            : const Color(0xFF4FC3F7);

        return Scaffold(
          body: AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  bgColor,
                  bgColor.withOpacity(0.6),
                  Colors.white,
                ],
              ),
            ),
            child: SafeArea(
              child: RefreshIndicator(
                onRefresh: () async {
                  context.read<WeatherBloc>().add(const WeatherRefreshEvent());
                  await Future.delayed(const Duration(seconds: 1));
                },
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 16,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () => context.read<WeatherBloc>().add(
                                    const WeatherLoadCurrentLocationEvent(),
                                  ),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.my_location,
                                        size: 16, color: Colors.white),
                                    SizedBox(width: 4),
                                    Text(
                                      'Joylashuv',
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 13),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () => _onSelectRegion(context, state),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.map,
                                        size: 16, color: Colors.white),
                                    SizedBox(width: 4),
                                    Text(
                                      'Viloyat',
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 13),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: _buildBody(context, state),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, WeatherState state) {
    if (state.isInitial || state.isLoading) {
      return const _LoadingView();
    }

    if (state.isError) {
      return _ErrorView(
        message: state.errorMessage ?? 'Noma\'lum xatolik',
        isNoInternet: state.isNoInternet,
        onRetry: () =>
            context.read<WeatherBloc>().add(const WeatherRefreshEvent()),
      );
    }

    if (state.isLoaded && state.weather != null) {
      return _WeatherContent(
        weather: state.weather!,
        selectedRegion: state.selectedRegion,
        getEmoji: _getWeatherEmoji,
      );
    }

    return const _LoadingView();
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(color: Colors.white),
          SizedBox(height: 16),
          Text(
            'Ob-havo yuklanmoqda...',
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({
    required this.message,
    required this.isNoInternet,
    required this.onRetry,
  });

  final String message;
  final bool isNoInternet;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isNoInternet ? Icons.wifi_off : Icons.cloud_off,
              size: 72,
              color: Colors.white.withOpacity(0.8),
            ),
            const SizedBox(height: 16),
            Text(
              isNoInternet ? 'Internet yo\'q' : 'Xatolik yuz berdi',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Qayta urinish'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.blueGrey,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeatherContent extends StatelessWidget {
  const _WeatherContent({
    required this.weather,
    required this.selectedRegion,
    required this.getEmoji,
  });

  final WeatherEntity weather;
  final RegionEntity? selectedRegion;
  final String Function(String) getEmoji;

  String _capitalizeFirst(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    final displayName = selectedRegion?.name ?? weather.cityName;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.location_on, color: Colors.white, size: 20),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  displayName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            getEmoji(weather.iconCode),
            style: const TextStyle(fontSize: 80),
          ),
          const SizedBox(height: 12),
          Text(
            '${weather.temperature.round()}°C',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 72,
              fontWeight: FontWeight.bold,
              height: 1,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _capitalizeFirst(weather.description),
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 20,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '↑ ${weather.tempMax.round()}°',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 16,
                ),
              ),
              const SizedBox(width: 16),
              Text(
                '↓ ${weather.tempMin.round()}°',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: WeatherInfoCard(
                      icon: Icons.thermostat,
                      label: 'His qilinadi',
                      value: '${weather.feelsLike.round()}°C',
                      color: Colors.deepOrange,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: WeatherInfoCard(
                      icon: Icons.water_drop,
                      label: 'Namlik',
                      value: '${weather.humidity}%',
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: WeatherInfoCard(
                      icon: Icons.air,
                      label: 'Shamol tezligi',
                      value: '${weather.windSpeed.toStringAsFixed(1)} m/s',
                      color: Colors.teal,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: WeatherInfoCard(
                      icon: Icons.device_thermostat,
                      label: 'Harorat',
                      value: '${weather.temperature.round()}°C',
                      color: Colors.purple,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Yangilash uchun pastga torting',
            style: TextStyle(
              color: Colors.grey.shade500,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
