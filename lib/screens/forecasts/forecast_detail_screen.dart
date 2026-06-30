import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_state.dart';
import '../../bloc/forecast/forecast_bloc.dart';
import '../../bloc/forecast/forecast_event.dart';
import '../../bloc/forecast/forecast_state.dart';
import '../../utils/nigeria_crops_data.dart';
import '../../widgets/charts_widget.dart';
import '../../widgets/disease_cad.dart';
import '../../widgets/risk_gauge.dart';


class ForecastDetailScreen extends StatefulWidget {
  final String? preselectedCrop;

  const ForecastDetailScreen({Key? key, this.preselectedCrop}) : super(key: key);

  @override
  State<ForecastDetailScreen> createState() => _ForecastDetailScreenState();
}

class _ForecastDetailScreenState extends State<ForecastDetailScreen> {
  String? _selectedCrop;
  bool _forecastGenerated = false;

  @override
  void initState() {
    super.initState();
    _selectedCrop = widget.preselectedCrop;
  }

  void _generateForecast() {
    if (_selectedCrop == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a crop'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final authState = context.read<AuthBloc>().state;
    if (authState is Authenticated) {
      context.read<ForecastBloc>().add(
        LoadForecast(
          cropType: _selectedCrop!,
          location: authState.user.farmLocation,
        ),
      );
      setState(() {
        _forecastGenerated = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Disease Forecast'),
      ),
      body: Column(
        children: [
          if (!_forecastGenerated) ...[
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Select Crop',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: _selectedCrop,
                    decoration: InputDecoration(
                      hintText: 'Choose a crop',
                      prefixIcon: const Icon(Icons.grass),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items: NigeriaCropsData.getCropNames()
                        .map((crop) => DropdownMenuItem(
                      value: crop,
                      child: Text(crop),
                    ))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedCrop = value;
                      });
                    },
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: _generateForecast,
                    icon: const Icon(Icons.analytics),
                    label: const Text('Generate Forecast'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF10B981),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ],
              ),
            ),
          ],
          Expanded(
            child: BlocBuilder<ForecastBloc, ForecastState>(
              builder: (context, state) {
                if (state is ForecastLoading) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CircularProgressIndicator(),
                        const SizedBox(height: 16),
                        const Text(
                          'Analyzing weather patterns...',
                          style: TextStyle(color: Color(0xFF6B7280)),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Running ML models...',
                          style: TextStyle(color: Color(0xFF6B7280)),
                        ),
                      ],
                    ),
                  );
                } else if (state is ForecastLoaded) {
                  return _buildForecastResults(state);
                } else if (state is ForecastError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 64,
                          color: Colors.red,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Error: ${state.message}',
                          style: const TextStyle(color: Colors.red),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _forecastGenerated = false;
                            });
                          },
                          child: const Text('Try Again'),
                        ),
                      ],
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildForecastResults(ForecastLoaded state) {
    final forecast = state.forecast;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            forecast.cropType,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF111827),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            forecast.location,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF6B7280),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: _getRiskColor(forecast.overallRiskScore)
                              .withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          forecast.riskLevel,
                          style: TextStyle(
                            color: _getRiskColor(forecast.overallRiskScore),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  RiskGauge(riskScore: forecast.overallRiskScore),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Risk Trend (7 Days)',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: RiskTrendChart(riskTrend: forecast.riskTrend),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Detected Diseases',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 12),
          ...forecast.diseases.map((disease) => DiseaseCard(disease: disease)),
          const SizedBox(height: 16),
          const Text(
            'Recommendations',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: forecast.recommendations
                    .map((rec) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.check_circle,
                        color: Color(0xFF10B981),
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          rec,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF374151),
                          ),
                        ),
                      ),
                    ],
                  ),
                ))
                    .toList(),
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              setState(() {
                _forecastGenerated = false;
              });
            },
            icon: const Icon(Icons.refresh),
            label: const Text('Generate New Forecast'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF10B981),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ],
      ),
    );
  }

  Color _getRiskColor(double risk) {
    if (risk < 0.3) return const Color(0xFF10B981);
    if (risk < 0.5) return const Color(0xFFF59E0B);
    if (risk < 0.7) return const Color(0xFFF97316);
    return const Color(0xFFEF4444);
  }
}