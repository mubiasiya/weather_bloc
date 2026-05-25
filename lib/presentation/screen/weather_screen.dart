import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/bloc/weather_bloc.dart';
import 'package:weather_app/presentation/widgets/weatherCard.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  @override
  void initState() {
    super.initState();

    context.read<WeatherBloc>().add(WeatherFetched());
  }

  IconData _getWeatherIcon(String sky) {
    switch (sky.toLowerCase()) {
      case 'clouds':
        return Icons.cloud;
      case 'rain':
        return Icons.thunderstorm;
      case 'clear':
        return Icons.wb_sunny;
      default:
        return Icons.wb_cloudy;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Current Weather'),
        centerTitle: true,
        actions: [],
      ),

      body: BlocBuilder<WeatherBloc, WeatherState>(
        builder: (context, state) {
          if (state is WeatherFailure) {
            return Center(
              child: Text(
                state.error,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }

          if (state is! WeatherSuccess) {
            return Center(child: CircularProgressIndicator());
          }

          final data = state.weathermodel;

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        children: [
                          Text(
                            '${data.currentTemp.toStringAsFixed(1)}°C',
                            style: const TextStyle(
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Icon(
                            _getWeatherIcon(data.currentSky),
                            size: 64,
                            color: Colors.blueAccent,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            data.currentSky.toUpperCase(),
                            style: const TextStyle(
                              fontSize: 20,
                              letterSpacing: 1.5,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 32),
                const Text(
                  'Additional Information',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),

                Row(
                  children: [
                    Expanded(
                      child: buildMetricCard(
                        icon: Icons.air,
                        label: 'Wind Speed',
                        value:
                            '${data.currentWindSpeed.toStringAsFixed(1)} m/s',
                        color: Colors.teal,
                      ),
                    ),
                    const SizedBox(width: 16),

                    Expanded(
                      child: buildMetricCard(
                        icon: Icons.compress,
                        label: 'Pressure',
                        value: '${data.currentPressure.toStringAsFixed(0)} hPa',
                        color: Colors.orange,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.black,
        
      child: IconButton(onPressed: (){
         context.read<WeatherBloc>().add(WeatherFetched());
      }, icon: Icon(Icons.refresh,color: Colors.white,)),
      ),
    );
  }
}
