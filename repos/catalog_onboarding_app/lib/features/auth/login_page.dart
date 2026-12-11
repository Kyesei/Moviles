// PLANTILLA DE ESTUDIO: catalog_onboarding_app/lib/features/auth/login_page.dart
// Función: Construye el formulario de ingreso y controla los campos de correo y contraseña.
// Referencia para comparar: Ejemplo: book_app/lib/features/auth/login_page.dart.
// Qué adaptar: La plantilla solo simula la navegación; integra un POST real y el manejo de token si el enunciado exige autenticación.

import 'package:catalog_onboarding_app/features/main/main_page.dart';
import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isHiddenPassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void signIn() {
    // ESTA PLANTILLA SOLO CONSTRUYE LA INTERFAZ.
    // Si el enunciado pide login real, aquí debes llamar al endpoint POST,
    // enviar email/password, interpretar la respuesta y manejar token/errores.
    if (emailController.text.trim().isEmpty || passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Completa correo y contraseña')),
      );
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MainPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Iniciar sesión')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.account_circle_outlined, size: 88),
                const SizedBox(height: 24),
                TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(labelText: 'Correo electrónico'),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: passwordController,
                  obscureText: isHiddenPassword,
                  decoration: InputDecoration(
                    labelText: 'Contraseña',
                    suffixIcon: IconButton(
                      onPressed: () => setState(() => isHiddenPassword = !isHiddenPassword),
                      icon: Icon(isHiddenPassword ? Icons.visibility_off : Icons.visibility),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(onPressed: signIn, child: const Text('Ingresar')),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
