import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studyflow/common/extensions/responsive_extension.dart';
import 'package:studyflow/common/widgets/custom_app_bar.dart';
import 'package:studyflow/common/widgets/custom_bottom_nav_bar.dart';
import 'package:studyflow/common/widgets/loading_widget.dart';
import 'package:studyflow/core/router/routes.dart';
import 'package:studyflow/features/pomodoro/ui/providers/pomodoro_provider.dart';
import 'package:studyflow/features/pomodoro/ui/widgets/index.dart';
import 'package:go_router/go_router.dart';

class PomodoroScreen extends StatefulWidget {
  const PomodoroScreen({Key? key}) : super(key: key);

  @override
  State<PomodoroScreen> createState() => _PomodoroScreenState();
}

class _PomodoroScreenState extends State<PomodoroScreen>
    with WidgetsBindingObserver {
  int _selectedBottomIndex = 1; // Índice de Pomodoro

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Pausa el temporizador cuando la app se pone en background
    if (state == AppLifecycleState.paused) {
      if (mounted) {
        context.read<PomodoroProvider>().pausePomodoro();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Pomodoro',
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'Información',
            onPressed: _showInfoDialog,
          ),
        ],
      ),
      body: Consumer<PomodoroProvider>(
        builder: (context, provider, child) {
          if (provider.currentSession == null) {
            return const LoadingWidget(message: 'Inicializando...');
          }

          return Stack(
            children: [
              // Fondo degradado
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      provider.currentSession!.isFocusSession
                          ? Colors.blue.withOpacity(0.1)
                          : Colors.green.withOpacity(0.1),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),

              // Contenido
              SingleChildScrollView(
                child: Padding(
                  padding: context.responsivePadding,
                  child: Column(
                    children: [
                      SizedBox(height: context.responsiveFontSize(12, 20, 28)),

                      // Información de sesión
                      SessionInfo(
                        completedSessions: provider.completedFocusSessions,
                        isFocusSession: provider.isFocusSession,
                        remainingSeconds: provider.currentSession!.remainingSeconds,
                      ),

                      SizedBox(height: context.responsiveFontSize(24, 32, 40)),

                      // Timer circular
                      PomodoroTimer(
                        session: provider.currentSession,
                        onTap: () {
                          // Flip card effect (opcional)
                        },
                      ),

                      SizedBox(height: context.responsiveFontSize(32, 40, 48)),

                      // Controles
                      TimerControls(
                        isRunning: provider.isRunning,
                        canStart: provider.canStart,
                        canPause: provider.canPause,
                        canReset: provider.canReset,
                        onStart: () => provider.startPomodoro(),
                        onPause: () => provider.pausePomodoro(),
                        onResume: () => provider.resumePomodoro(),
                        onReset: () => provider.resetPomodoro(),
                      ),

                      SizedBox(height: context.responsiveFontSize(24, 32, 40)),

                      // Presets rápidos
                      _buildPresetsSection(context, provider),

                      SizedBox(height: context.responsiveFontSize(24, 32, 40)),

                      // Historial/Estadísticas
                      _buildStatsSection(context, provider),

                      SizedBox(height: context.responsiveFontSize(24, 32, 40)),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _selectedBottomIndex,
        onTabChanged: (index) {
          setState(() => _selectedBottomIndex = index);
          _handleBottomNavigation(index);
        },
        items: [
          BottomNavItem(
            icon: Icons.collections_bookmark,
            label: 'Tarjetas',
            index: 0,
          ),
          BottomNavItem(
            icon: Icons.timer,
            label: 'Pomodoro',
            index: 1,
          ),
        ],
      ),
    );
  }

  Widget _buildPresetsSection(
    BuildContext context,
    PomodoroProvider provider,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Presets Rápidos',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontSize: context.responsiveFontSize(16, 18, 20),
          ),
        ),
        SizedBox(height: context.responsiveFontSize(12, 16, 20)),
        Row(
          children: [
            Expanded(
              child: _buildPresetButton(
                context,
                '25 min\nEnfoque',
                () => provider.startPomodoro(
                  isFocusSession: true,
                  focusDuration: 1500,
                ),
              ),
            ),
            SizedBox(width: context.responsiveFontSize(8, 12, 16)),
            Expanded(
              child: _buildPresetButton(
                context,
                '5 min\nDescanso',
                () => provider.startPomodoro(
                  isFocusSession: false,
                  breakDuration: 300,
                ),
              ),
            ),
            SizedBox(width: context.responsiveFontSize(8, 12, 16)),
            Expanded(
              child: _buildPresetButton(
                context,
                '15 min\nDescanso largo',
                () => provider.startPomodoro(
                  isFocusSession: false,
                  breakDuration: 900,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPresetButton(
    BuildContext context,
    String label,
    VoidCallback onPressed,
  ) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(
          vertical: context.responsiveFontSize(12, 16, 20),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: context.responsiveFontSize(10, 12, 14),
          fontWeight: FontWeight.w500,
          height: 1.3,
        ),
      ),
    );
  }

  Widget _buildStatsSection(
    BuildContext context,
    PomodoroProvider provider,
  ) {
    return Container(
      padding: EdgeInsets.all(context.responsiveFontSize(16, 20, 24)),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).primaryColor.withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Hoy',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontSize: context.responsiveFontSize(14, 16, 18),
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: context.responsiveFontSize(12, 16, 20)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatCard(
                context,
                'Sesiones',
                '${provider.completedFocusSessions}',
                Icons.done_all,
                Colors.green,
              ),
              _buildStatCard(
                context,
                'Tiempo Total',
                '${provider.completedFocusSessions * 25} min',
                Icons.schedule,
                Colors.blue,
              ),
              _buildStatCard(
                context,
                'Racha',
                '${provider.completedFocusSessions > 0 ? 1 : 0}',
                Icons.local_fire_department,
                Colors.orange,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Column(
      children: [
        Icon(
          icon,
          size: context.responsiveFontSize(20, 24, 28),
          color: color,
        ),
        SizedBox(height: context.responsiveFontSize(4, 6, 8)),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontSize: context.responsiveFontSize(14, 16, 18),
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: context.responsiveFontSize(2, 4, 6)),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: context.responsiveFontSize(10, 12, 14),
          ),
        ),
      ],
    );
  }

  void _showInfoDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('¿Qué es Pomodoro?'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'La Técnica Pomodoro es un método de gestión del tiempo que utiliza un temporizador para dividir el trabajo en intervalos enfocados.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              SizedBox(height: context.responsiveFontSize(16, 20, 24)),
              _buildInfoStep(context, '1', '25 minutos de enfoque',
                  'Trabaja en una tarea sin distracciones'),
              _buildInfoStep(context, '2', '5 minutos de descanso',
                  'Descansa y recarga energía'),
              _buildInfoStep(context, '3', 'Repite',
                  'Después de 4 ciclos, toma un descanso más largo'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Entendido'),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoStep(
    BuildContext context,
    String number,
    String title,
    String description,
  ) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.responsiveFontSize(12, 16, 20)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: context.responsiveFontSize(14, 16, 18),
            backgroundColor: Theme.of(context).primaryColor,
            child: Text(
              number,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: context.responsiveFontSize(12, 16, 20)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _handleBottomNavigation(int index) {
    if (index == 0) {
      // Ir a Albums
      context.pushNamed(AppRoutes.albums);
    }
    // index == 1 ya está en Pomodoro
  }
}