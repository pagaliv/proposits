import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:proposits/core/extensions/build_context_x.dart';
import 'package:proposits/core/theme/app_spacing.dart';
import 'package:proposits/features/auth/data/auth_api.dart';
import 'package:proposits/features/auth/domain/auth_controller.dart';

class AuthPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends ConsumerState<AuthPage> {
  static final _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isSignUp = false;
  bool _obscurePassword = true;
  bool _submitting = false;
  String? _error;
  String? _info;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return context.l10n.authEmailRequired;
    if (!_emailPattern.hasMatch(email)) return context.l10n.authEmailInvalid;
    return null;
  }

  String? _validatePassword(String? value) {
    final password = value ?? '';
    if (password.isEmpty) return context.l10n.authPasswordRequired;
    if (password.length < 6) return context.l10n.authPasswordTooShort;
    return null;
  }

  Future<void> _submit() async {
    if (_submitting) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _submitting = true;
      _error = null;
      _info = null;
    });
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    try {
      final controller = ref.read(authControllerProvider.notifier);
      if (_isSignUp) {
        final needsConfirmation = await controller.signUp(email, password);
        if (!mounted) return;
        setState(() {
          _submitting = false;
          if (needsConfirmation) _info = context.l10n.authConfirmEmailSent;
        });
      } else {
        await controller.signIn(email, password);
        if (!mounted) return;
        setState(() => _submitting = false);
      }
    } on AuthException catch (error) {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _error = _messageFor(context, error.code);
      });
    } on Exception {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _error = context.l10n.authUnknownError;
      });
    }
  }

  String _messageFor(BuildContext context, AuthErrorCode code) {
    final l10n = context.l10n;
    return switch (code) {
      AuthErrorCode.invalidCredentials => l10n.authInvalidCredentials,
      AuthErrorCode.emailNotConfirmed => l10n.authEmailNotConfirmed,
      AuthErrorCode.emailInUse => l10n.authEmailInUse,
      AuthErrorCode.weakPassword => l10n.authWeakPassword,
      AuthErrorCode.invalidEmail => l10n.authEmailInvalid,
      AuthErrorCode.rateLimited => l10n.authRateLimited,
      AuthErrorCode.network => l10n.authNetworkError,
      AuthErrorCode.notConfigured => l10n.authNotConfigured,
      AuthErrorCode.unknown => l10n.authUnknownError,
    };
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authControllerProvider);
    if (auth.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final colors = context.colors;
    final textTheme = context.textTheme;
    final l10n = context.l10n;
    final error = _error;
    final info = _info;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: AutofillGroup(
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: colors.accentSoft,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.wb_sunny_outlined,
                          size: 32,
                          color: colors.accentInk,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        _isSignUp ? l10n.authSignUpTitle : l10n.authSignInTitle,
                        style: textTheme.headlineMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        _isSignUp
                            ? l10n.authSignUpSubtitle
                            : l10n.authSignInSubtitle,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.textSecondary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        decoration: BoxDecoration(
                          color: colors.surface,
                          borderRadius: BorderRadius.circular(AppRadii.xl),
                          border: Border.all(color: colors.borderSoft),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              autocorrect: false,
                              enableSuggestions: false,
                              autofillHints: const [AutofillHints.email],
                              decoration: InputDecoration(
                                labelText: l10n.authEmailLabel,
                                hintText: l10n.authEmailHint,
                                prefixIcon: const Icon(
                                  Icons.alternate_email_rounded,
                                ),
                              ),
                              validator: _validateEmail,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              textInputAction: TextInputAction.done,
                              autofillHints: [
                                if (_isSignUp)
                                  AutofillHints.newPassword
                                else
                                  AutofillHints.password,
                              ],
                              onFieldSubmitted: (_) => _submit(),
                              decoration: InputDecoration(
                                labelText: l10n.authPasswordLabel,
                                hintText: l10n.authPasswordHint,
                                prefixIcon: const Icon(
                                  Icons.lock_outline_rounded,
                                ),
                                suffixIcon: IconButton(
                                  onPressed: () => setState(
                                    () => _obscurePassword = !_obscurePassword,
                                  ),
                                  tooltip: _obscurePassword
                                      ? l10n.authShowPassword
                                      : l10n.authHidePassword,
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                  ),
                                ),
                              ),
                              validator: _validatePassword,
                            ),
                            if (error != null) ...[
                              const SizedBox(height: AppSpacing.md),
                              _MessageBanner(
                                icon: Icons.error_outline_rounded,
                                message: error,
                                foreground: colors.dangerInk,
                                background: colors.dangerSoft,
                              ),
                            ],
                            if (info != null) ...[
                              const SizedBox(height: AppSpacing.md),
                              _MessageBanner(
                                icon: Icons.mark_email_read_outlined,
                                message: info,
                                foreground: colors.primaryInk,
                                background: colors.primarySoft,
                              ),
                            ],
                            const SizedBox(height: AppSpacing.lg),
                            FilledButton(
                              onPressed: _submitting ? null : _submit,
                              child: _submitting
                                  ? SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: colors.onPrimary,
                                      ),
                                    )
                                  : Text(
                                      _isSignUp
                                          ? l10n.authSignUpAction
                                          : l10n.authSignInAction,
                                    ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            TextButton(
                              onPressed: _submitting
                                  ? null
                                  : () => setState(() {
                                      _isSignUp = !_isSignUp;
                                      _error = null;
                                      _info = null;
                                    }),
                              child: Text(
                                _isSignUp
                                    ? l10n.authSwitchToSignIn
                                    : l10n.authSwitchToSignUp,
                              ),
                            ),
                          ],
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
    );
  }
}

class _MessageBanner extends StatelessWidget {
  const new({
    required this.icon,
    required this.message,
    required this.foreground,
    required this.background,
  });

  final IconData icon;
  final String message;
  final Color foreground;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadii.md),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: foreground),
          const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: Text(
              message,
              style: context.textTheme.bodySmall?.copyWith(color: foreground),
            ),
          ),
        ],
      ),
    );
  }
}
