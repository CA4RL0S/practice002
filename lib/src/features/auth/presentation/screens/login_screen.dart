import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../home/presentation/screens/home_screen.dart'; // Importa la nueva pantalla de inicio
import '../../application/login_cubit.dart';
import '../../application/login_state.dart';

// Este widget provee el Cubit al árbol de widgets.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Inicio de Sesión'),
        ),
        // Se usa SingleChildScrollView para evitar que el teclado
        // cause un desbordamiento de píxeles en pantallas pequeñas.
        body: const SingleChildScrollView(
          child: LoginForm(),
        ),
      ),
    );
  }
}

// Este widget contiene el formulario y maneja tanto el estado local como el compartido.
class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  // Estado local (efímero) para la visibilidad de la contraseña.
  bool _isPasswordObscured = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 1. Logo de la aplicación
            SizedBox(
              height: 150,
              child: Image.asset('assets/images/logo_app.png'), // Asegúrate que el nombre coincida con tu archivo
            ),
            const SizedBox(height: 24),

            // 2. Campo de Email
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Email Address',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || !value.contains('@')) {
                  return 'Please enter a valid email';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // 3. Campo de Contraseña (usa setState para el estado local)
            TextFormField(
              obscureText: _isPasswordObscured,
              decoration: InputDecoration(
                labelText: 'Password',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: Icon(
                    _isPasswordObscured ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      _isPasswordObscured = !_isPasswordObscured;
                    });
                  },
                ),
              ),
              validator: (value) {
                if (value == null || value.length < 6) {
                  return 'Password must be at least 6 characters';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // 4. "Recordarme" (usa Cubit para el estado compartido)
            BlocBuilder<LoginCubit, LoginState>(
              builder: (context, state) {
                return CheckboxListTile(
                  title: const Text('Remember Me'),
                  value: state.isRememberMeChecked,
                  onChanged: (newValue) {
                    context.read<LoginCubit>().toggleRememberMe(newValue ?? false);
                  },
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding: EdgeInsets.zero,
                );
              },
            ),
            const SizedBox(height: 24),

            // 5. Botón de Login con Navegación
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: const StadiumBorder(),
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
              onPressed: () {
                // Valida los campos del formulario
                if (_formKey.currentState!.validate()) {
                  // Muestra un mensaje de éxito
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Processing Data...')),
                  );
                  // Navega a la pantalla de inicio y reemplaza la actual
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const HomeScreen()),
                  );
                }
              },
              child: const Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}