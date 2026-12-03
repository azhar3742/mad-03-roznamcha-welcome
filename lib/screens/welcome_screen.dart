
import 'package:material_ui/material_ui.dart';

/// Step 1 of Roznamcha: the welcome screen.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // TODO 6: First Spacer
              const Spacer(),

              // TODO 2: Illustration
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 240,
                    height: 240,
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Image.asset(
                    'assets/images/welcome.png',
                    width: 180,
                    height: 180,
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // TODO 3: App name and greeting
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Roznamcha',
                    textAlign: TextAlign.center,
                    style: text.displaySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Assalam o Alaikum! Keep a diary of your days.',
                    textAlign: TextAlign.center,
                    style: text.bodyLarge?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // TODO 4: Feature items
              Row(
                children: [
                  Expanded(
                    child: FeatureItem(Icons.edit_note, 'Write'),
                  ),
                  Expanded(
                    child: FeatureItem(Icons.mood, 'Mood'),
                  ),
                  Expanded(
                    child: FeatureItem(Icons.lock_outline, 'Private'),
                  ),
                ],
              ),

              // TODO 6: Second Spacer
              const Spacer(),

              // TODO 5: Get started button
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: () {},
                      child: const Text('Get started'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Feature item: an icon above a label.
class FeatureItem extends StatelessWidget {
  const FeatureItem(this.icon, this.label, {super.key});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      children: [
        Icon(
          icon,
          size: 32,
          color: colors.primary,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.labelLarge,
        ),
      ],
    );
  }
}
