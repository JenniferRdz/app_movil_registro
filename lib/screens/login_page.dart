import 'package:flutter/material.dart';
import 'package:app_movil_registro/theme/app_theme.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _controlController = TextEditingController();
  final _passwordController = TextEditingController();
  String _rolSeleccionado = 'Alumno';

  void _login() {
    if (_rolSeleccionado == 'Alumno') {
      Navigator.pushReplacementNamed(context, '/homeAlumno');
    } else {
      Navigator.pushReplacementNamed(context, '/homeAdmin');
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = AppColors.primary;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: color.withOpacity(0.1),
                  child: Icon(Icons.school, color: color, size: 32),
                ),
                const SizedBox(height: 12),
                Text(
                  'Créditos Complementarios',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                const SizedBox(height: 24),
                TextField(
                  controller: _controlController,
                  decoration: const InputDecoration(
                    labelText: 'Número de control',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.badge_outlined),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _passwordController,
                  decoration: const InputDecoration(
                    labelText: 'Contraseña',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock_outline),
                  ),
                  obscureText: true,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: _rolSeleccionado,
                  decoration: const InputDecoration(
                    labelText: 'Rol',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'Alumno', child: Text('Alumno')),
                    DropdownMenuItem(
                        value: 'Administrador', child: Text('Administrador')),
                  ],
                  onChanged: (v) => setState(() => _rolSeleccionado = v!),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _login,
                    icon: const Icon(Icons.login),
                    label: const Text('Entrar'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
