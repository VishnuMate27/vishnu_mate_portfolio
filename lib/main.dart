import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/portfolio_repository.dart';
import 'presentation/viewmodels/portfolio_viewmodel.dart';
import 'presentation/screens/portfolio_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to portrait on small phones; allow landscape on tablets/web.
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  runApp(
    // Provide the ViewModel to the entire widget tree.
    ChangeNotifierProvider(
      create: (_) => PortfolioViewModel(PortfolioRepository.instance),
      child: const PortfolioApp(),
    ),
  );
}

/// Root application widget.
/// Reads [PortfolioViewModel.themeMode] to dynamically switch themes.
class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PortfolioViewModel>();

    return MaterialApp(
      title: 'Vishnu Mate — Flutter Developer',
      debugShowCheckedModeBanner: false,
      themeMode: vm.themeMode,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: const PortfolioScreen(),
    );
  }
}
