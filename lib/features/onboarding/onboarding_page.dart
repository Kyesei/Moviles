// PLANTILLA DE ESTUDIO: catalog_onboarding_app/lib/features/onboarding/onboarding_page.dart
// Función: Muestra la secuencia de introducción mediante PageView e implementa avanzar, saltar y finalizar.
// Referencia para comparar: Ejemplo: book_app/lib/features/onboarding/onboarding_page.dart.
// Qué adaptar: Cambia la lista de páginas, textos, iconos o imágenes; agrega almacenamiento si el onboarding solo debe salir una vez.

import 'package:catalog_onboarding_app/features/auth/login_page.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController pageController = PageController();
  int currentPage = 0;

  // REEMPLAZAR títulos, descripciones e íconos con el propósito de la app.
  final List<OnboardingData> pages = const [
    OnboardingData(
      title: 'AQUI NOMBRE / BIENVENIDA',
      description: 'AQUI EXPLICA BREVEMENTE DE QUE TRATA LA APLICACION.',
      icon: Icons.phone_android,
    ),
    OnboardingData(
      title: 'AQUI FUNCIONALIDAD 1',
      description: 'AQUI EXPLICA LA PRIMERA FUNCIONALIDAD PRINCIPAL.',
      icon: Icons.explore_outlined,
    ),
    OnboardingData(
      title: 'AQUI FUNCIONALIDAD 2',
      description: 'AQUI EXPLICA EL BENEFICIO O LA SEGUNDA FUNCIONALIDAD.',
      icon: Icons.favorite_border,
    ),
  ];

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void nextPage() {
    if (currentPage < pages.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      finishOnboarding();
    }
  }

  void finishOnboarding() {
    // TODO: Si el enunciado exige mostrar onboarding solo la primera vez,
    // guardar un booleano (por ejemplo onboardingCompleted=true) con
    // shared_preferences y comprobarlo antes de elegir la pantalla inicial.
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: finishOnboarding,
                  child: const Text('Saltar'),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: pageController,
                  itemCount: pages.length,
                  onPageChanged: (index) => setState(() => currentPage = index),
                  itemBuilder: (context, index) {
                    final page = pages[index];
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 190,
                          height: 190,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primaryContainer,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            page.icon,
                            size: 92,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 40),
                        Text(
                          page.title,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          page.description,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ],
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  pages.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: currentPage == index ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: currentPage == index
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.outlineVariant,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: nextPage,
                  child: Text(currentPage == pages.length - 1 ? 'Comenzar' : 'Siguiente'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OnboardingData {
  final String title;
  final String description;
  final IconData icon;

  const OnboardingData({
    required this.title,
    required this.description,
    required this.icon,
  });
}
