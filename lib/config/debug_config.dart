import 'package:flutter/foundation.dart';

/// Classe para gerenciar configurações de debug
class DebugConfig {
  /// Verifica se o app está em modo debug
  static bool get isDebugMode => kDebugMode;
  
  /// Verifica se o app está em modo release
  static bool get isReleaseMode => kReleaseMode;
  
  /// Verifica se o app está em modo profile
  static bool get isProfileMode => kProfileMode;
  
  /// Configurações de debug para MaterialApp
  static const bool showDebugBanner = false;
  static const bool showMaterialGrid = false;
  static const bool showPerformanceOverlay = false;
  static const bool showSemanticsDebugger = false;
  
  /// Configurações de logging
  static bool get enableDebugPrint => isDebugMode;
  static bool get enableVerboseLogging => isDebugMode;
  
  /// Configurações de performance
  static bool get enablePerformanceTracking => isDebugMode;
  static bool get enableFrameRateMonitoring => isDebugMode;
  
  /// Configurações de desenvolvimento
  static bool get enableHotReload => isDebugMode;
  static bool get enableDevTools => isDebugMode;
  
  /// Método para configurar debugPrint baseado no modo
  static void configureDebugPrint() {
    if (!enableDebugPrint) {
      debugPrint = (String? message, {int? wrapWidth}) {};
    }
  }
  
  /// Método para obter informações do modo atual
  static String getCurrentMode() {
    if (isDebugMode) return 'DEBUG';
    if (isReleaseMode) return 'RELEASE';
    if (isProfileMode) return 'PROFILE';
    return 'UNKNOWN';
  }
}
