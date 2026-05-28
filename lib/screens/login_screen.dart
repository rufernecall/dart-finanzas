import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dart_finanzas/theme/zenith_theme.dart';
import 'package:dart_finanzas/services/data_service.dart';
import 'package:dart_finanzas/screens/dashboard_screen.dart';

/// SCREEN: ZENITH PREMIUM LOGIN WITH GLASSMORPHISM
/// Elegant Dark Mode, custom-rendered inputs, harmonious HSL palettes, and fluid GPU animations.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  final TextEditingController _tokenController = TextEditingController();
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutBack,
    ));

    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _tokenController.dispose();
    super.dispose();
  }

  Future<void> _loginConToken(String token) async {
    if (token.isEmpty) {
      setState(() {
        _errorMessage = 'Por favor, ingrese un Token o clave válida.';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final dataService = context.read<DataService>();
      
      // Iniciar sesión en el servicio de datos
      dataService.iniciarSesionUsuario(token);

      // Intentar pull inicial selectivo
      await dataService.descargarDeltasDesdeWorker();

      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) => const DashboardScreen(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 500),
          ),
        );
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Error de conexión con D1: $e';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _bypassOffline() {
    // Entrar en modo local puro sin sincronización en la nube
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => const DashboardScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Fondo Dinámico Aura Resplandeciente
          Positioned(
            top: -150,
            left: -150,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: ZenithTheme.primary.withValues(alpha: 0.20),
                    blurRadius: 120.0,
                    spreadRadius: 80.0,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: -150,
            right: -150,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: ZenithTheme.purple.withValues(alpha: 0.15),
                    blurRadius: 120.0,
                    spreadRadius: 80.0,
                  ),
                ],
              ),
            ),
          ),

          // Contenido Central
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: Container(
                      padding: const EdgeInsets.all(32.0),
                      decoration: BoxDecoration(
                        color: ZenithTheme.cardBg.withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(
                          color: ZenithTheme.border.withValues(alpha: 0.12),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.4),
                            blurRadius: 30,
                            offset: const Offset(0, 15),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Isotipo de la Aplicación
                          Center(
                            child: Container(
                              width: 64,
                              height: 64,
                              decoration: const BoxDecoration(
                                gradient: ZenithTheme.primaryGradient,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.account_balance_rounded,
                                color: Colors.white,
                                size: 32,
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Título y Subtítulo
                          Text(
                            'Zenith Ledger',
                            textAlign: TextAlign.center,
                            style: ZenithTheme.titleLarge.copyWith(
                              fontSize: 26,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.5,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Gestión Patrimonial Offline-First con Sincronización en la Nube',
                            textAlign: TextAlign.center,
                            style: ZenithTheme.bodyMedium.copyWith(
                              color: ZenithTheme.textSecondary.withValues(alpha: 0.7),
                            ),
                          ),
                          const SizedBox(height: 36),

                          // Campo del Token JWT / Clave de Acceso
                          Text(
                            'Token de Seguridad / Clave API',
                            style: ZenithTheme.labelSmall.copyWith(
                              color: ZenithTheme.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _tokenController,
                            obscureText: true,
                            style: ZenithTheme.bodyMedium.copyWith(color: Colors.white),
                            decoration: InputDecoration(
                              hintText: 'Ingresa tu JWT de Firebase o API Secret...',
                              hintStyle: ZenithTheme.bodyMedium.copyWith(
                                color: ZenithTheme.textSecondary.withValues(alpha: 0.4),
                              ),
                              prefixIcon: Icon(
                                Icons.vpn_key_rounded,
                                color: ZenithTheme.textSecondary.withValues(alpha: 0.6),
                                size: 20,
                              ),
                              filled: true,
                              fillColor: ZenithTheme.cardBgLight.withValues(alpha: 0.5),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide(
                                  color: ZenithTheme.border.withValues(alpha: 0.1),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(
                                  color: ZenithTheme.primary,
                                ),
                              ),
                            ),
                            onSubmitted: (val) => _loginConToken(val),
                          ),
                          
                          if (_errorMessage != null) ...[
                            const SizedBox(height: 12),
                            Text(
                              _errorMessage!,
                              style: TextStyle(
                                color: ZenithTheme.danger,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],

                          const SizedBox(height: 24),

                          // Botón de Inicio de Sesión
                          ElevatedButton(
                            onPressed: _isLoading ? null : () => _loginConToken(_tokenController.text),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: ZenithTheme.primary,
                              foregroundColor: Colors.white,
                              shadowColor: ZenithTheme.primary.withValues(alpha: 0.35),
                              elevation: 8,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: _isLoading
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.5,
                                      color: Colors.white,
                                    ),
                                  )
                                : Text(
                                    'Conectar con D1 Cloud',
                                    style: ZenithTheme.bodyLarge.copyWith(
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 0.2,
                                    ),
                                  ),
                          ),

                          const SizedBox(height: 20),

                          // Enlace de Modo Local Puro
                          GestureDetector(
                            onTap: _isLoading ? null : _bypassOffline,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8.0),
                              child: Text(
                                'Continuar en modo local Offline',
                                textAlign: TextAlign.center,
                                style: ZenithTheme.labelSmall.copyWith(
                                  color: ZenithTheme.purple,
                                  decoration: TextDecoration.underline,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
