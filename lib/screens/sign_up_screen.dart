import 'package:material_ui/material_ui.dart';

import '../core/app_colors.dart';
import '../core/locale_controller.dart';
import '../l10n/app_localizations.dart';
import '../routes/fade_page_route.dart';
import '../utils/validators.dart';
import 'first_project_screen.dart';
import 'shopping_screen.dart';

/// The sign up form from phase 4: four validated fields, a success dialog and a
/// fade transition to the shopping screen.
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  /// Validates the form, shows the success dialog and then fades to the shop.
  Future<void> _submit() async {
    final AppLocalizations localizations = AppLocalizations.of(context);
    if (!_formKey.currentState!.validate()) {
      return;
    }
    await showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(localizations.accountCreatedTitle),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(localizations.dialogOkButton),
            ),
          ],
        );
      },
    );
    if (!mounted) {
      return;
    }
    await Navigator.of(context).pushReplacement(
      FadePageRoute<void>(builder: (BuildContext context) => const ShoppingScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context);
    final bool isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.signUpTitle),
        actions: <Widget>[
          IconButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (BuildContext context) => const FirstProjectScreen(),
              ),
            ),
            tooltip: localizations.openFirstProjectTooltip,
            icon: const Icon(Icons.image_outlined),
          ),
          IconButton(
            onPressed: LocaleController.toggle,
            tooltip: isArabic
                ? localizations.switchToEnglishTooltip
                : localizations.switchToArabicTooltip,
            icon: const Icon(Icons.translate),
          ),
        ],
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            children: <Widget>[
              const SizedBox(height: 8),
              Image.asset('assets/images/store_logo.png', height: 96),
              const SizedBox(height: 20),
              _SignUpField(
                controller: _nameController,
                label: localizations.fullNameLabel,
                icon: Icons.person_outline,
                validator: (String? value) => Validators.fullName(value, localizations),
              ),
              _SignUpField(
                controller: _emailController,
                label: localizations.emailLabel,
                icon: Icons.mail_outline,
                keyboardType: TextInputType.emailAddress,
                validator: (String? value) => Validators.email(value, localizations),
              ),
              _SignUpField(
                controller: _passwordController,
                label: localizations.passwordLabel,
                icon: Icons.lock_outline,
                obscureText: true,
                validator: (String? value) => Validators.password(value, localizations),
              ),
              _SignUpField(
                controller: _confirmController,
                label: localizations.confirmPasswordLabel,
                icon: Icons.lock_reset_outlined,
                obscureText: true,
                validator: (String? value) => Validators.confirmPassword(
                  value,
                  _passwordController.text,
                  localizations,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 52,
                child: FilledButton(
                  onPressed: _submit,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  child: Text(localizations.createAccountButton),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One labelled field of the sign up form. Kept private because nothing else uses it.
class _SignUpField extends StatelessWidget {
  const _SignUpField({
    required this.controller,
    required this.label,
    required this.icon,
    required this.validator,
    this.keyboardType,
    this.obscureText = false,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;
  final FormFieldValidator<String> validator;
  final TextInputType? keyboardType;
  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        validator: validator,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          filled: true,
          fillColor: AppColors.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFF0E2D6)),
          ),
        ),
      ),
    );
  }
}
