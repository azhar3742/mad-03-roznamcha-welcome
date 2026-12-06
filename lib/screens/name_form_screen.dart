import 'package:material_ui/material_ui.dart';

/// Step 2 of Roznamcha: the form that asks for the user's name.
class NameFormScreen extends StatefulWidget {
  const NameFormScreen({super.key, required this.onSubmit});

  final ValueChanged<String> onSubmit;

  @override
  State<NameFormScreen> createState() => _NameFormScreenState();
}

class _NameFormScreenState extends State<NameFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  // TODO 3: Dispose the controller.
  @override
  void dispose() {
    print('DISPOSE CALLED');
    _nameController.dispose();
    super.dispose();
  }

  // TODO 4: Validate the name.
  String? _validateName(String? value) {
    print('VALIDATOR CALLED: $value');

    final name = value?.trim() ?? '';

    if (name.isEmpty) {
      return 'Please enter your name.';
    }

    if (name.length < 2) {
      return 'A name needs at least 2 letters.';
    }

    return null;
  }

  // TODO 5: Submit a valid name.
  void _submit() {
    print('SUBMIT CALLED');

    if (_formKey.currentState!.validate()) {
      final name = _nameController.text.trim();
      print('VALID NAME: $name');
      widget.onSubmit(name);
    } else {
      print('VALIDATION FAILED');
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'What is your name?',
                  style: text.headlineMedium?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Roznamcha uses it to greet you.',
                  style: text.bodyLarge?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 32),
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Your name',
                    hintText: 'For example, Ali',
                    border: OutlineInputBorder(),
                  ),
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.done,
                  validator: _validateName,
                  onFieldSubmitted: (_) => _submit(),
                ),
                const SizedBox(height: 24),
                FilledButton(onPressed: _submit, child: const Text('Continue')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
