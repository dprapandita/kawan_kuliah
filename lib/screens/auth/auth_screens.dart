import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../providers/auth_provider.dart';
import '../../theme.dart';
import '../../widgets/ui.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      backgroundColor: p.pageBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
        ),
      ),
    );
  }
}

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _email = TextEditingController(text: 'muhammadalhadi2007@gmail.com');
  final _password = TextEditingController(text: 'alhadi123');
  String? _emailError;
  String? _passwordError;
  bool _hidePassword = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    final email = _email.text.trim();
    final password = _password.text;
    setState(() {
      _emailError = email.isEmpty
          ? 'Email Wajib Diisi'
          : (!email.contains('@') || !email.contains('.'))
              ? 'Format email tidak valid'
              : null;
      _passwordError = password.isEmpty
          ? 'Password Wajib Diisi'
          : (password.length < 6 ? 'Password minimal 6 karakter' : null);
    });
    if (_emailError != null || _passwordError != null) return;

    ref.read(authProvider.notifier).login(email);
    context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return AuthPage(
      children: [
        const SizedBox(height: 12),
        Center(child: Image.asset('assets/images/illustration_login.png', width: 290)),
        const SizedBox(height: 4),
        Text(
          'Masuk',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: p.primaryStrong),
        ),
        const SizedBox(height: 22),
        AppField(
          label: 'Email',
          hint: 'Masukkan Email Anda',
          controller: _email,
          error: _emailError,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 14),
        AppField(
          label: 'Password',
          hint: 'Masukkan Password',
          controller: _password,
          error: _passwordError,
          obscure: _hidePassword,
          showObscureToggle: true,
          onToggleObscure: () => setState(() => _hidePassword = !_hidePassword),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: LinkText(label: 'Lupa Password', onPressed: () => context.push('/forgot-password')),
        ),
        const SizedBox(height: 18),
        PrimaryButton(label: 'Masuk', onPressed: _submit),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Tidak Punya Akun? ', style: TextStyle(fontSize: 12, color: p.textBody)),
            LinkText(label: 'Daftar', onPressed: () => context.push('/register')),
          ],
        ),
      ],
    );
  }
}

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _university = TextEditingController();
  final _faculty = TextEditingController();
  final _major = TextEditingController();
  final _password = TextEditingController();
  final Map<String, String?> _errors = <String, String?>{};
  bool _hidePassword = true;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _university.dispose();
    _faculty.dispose();
    _major.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    final email = _email.text.trim();
    setState(() {
      _errors['name'] = _name.text.trim().isEmpty ? 'Nama Wajib Diisi' : null;
      _errors['email'] = email.isEmpty
          ? 'Email Wajib Diisi'
          : (!email.contains('@') || !email.contains('.'))
              ? 'Format email tidak valid'
              : null;
      _errors['university'] = _university.text.trim().isEmpty ? 'Universitas Wajib Diisi' : null;
      _errors['faculty'] = _faculty.text.trim().isEmpty ? 'Fakultas Wajib Diisi' : null;
      _errors['major'] = _major.text.trim().isEmpty ? 'Program Studi Wajib Diisi' : null;
      _errors['password'] =
          _password.text.isEmpty ? 'Password Wajib Diisi' : (_password.text.length < 6 ? 'Password minimal 6 karakter' : null);
    });
    if (_errors.values.any((e) => e != null)) return;

    final first = _name.text.trim().split(RegExp(r'\s+')).first;
    ref.read(authProvider.notifier).register(
          name: _name.text.trim(),
          email: email,
          university: _university.text.trim(),
          faculty: _faculty.text.trim(),
          major: _major.text.trim(),
          nickname: first,
          semester: 1,
        );
    context.push('/verify-email', extra: email);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return AuthPage(
      children: [
        const SizedBox(height: 16),
        Text(
          'Masukkan Identitas Anda',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: p.primaryStrong),
        ),
        const SizedBox(height: 20),
        AppField(label: 'Nama Lengkap', hint: 'Contoh : Arifan Dzaki', controller: _name, error: _errors['name']),
        const SizedBox(height: 12),
        AppField(
          label: 'Email',
          hint: 'Contoh : emailku@gmail.com',
          controller: _email,
          error: _errors['email'],
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 12),
        AppField(
          label: 'Universitas',
          hint: 'Contoh : Universitas Jember',
          controller: _university,
          error: _errors['university'],
        ),
        const SizedBox(height: 12),
        AppField(label: 'Fakultas', hint: 'Contoh : Ilmu Komputer', controller: _faculty, error: _errors['faculty']),
        const SizedBox(height: 12),
        AppField(
          label: 'Program Studi',
          hint: 'Contoh : Teknologi Informasi',
          controller: _major,
          error: _errors['major'],
        ),
        const SizedBox(height: 12),
        AppField(
          label: 'Password',
          hint: 'Contoh : password123',
          controller: _password,
          error: _errors['password'],
          obscure: _hidePassword,
          showObscureToggle: true,
          onToggleObscure: () => setState(() => _hidePassword = !_hidePassword),
        ),
        const SizedBox(height: 24),
        PrimaryButton(label: 'Daftar', onPressed: _submit),
      ],
    );
  }
}

class EmailVerifyScreen extends ConsumerStatefulWidget {
  const EmailVerifyScreen({super.key, this.email = 'muhammadalhadi2007@gmail.com'});

  final String email;

  @override
  ConsumerState<EmailVerifyScreen> createState() => _EmailVerifyScreenState();
}

class _EmailVerifyScreenState extends ConsumerState<EmailVerifyScreen> {
  late final TextEditingController _email = TextEditingController(text: widget.email);
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  void _send() {
    final value = _email.text.trim();
    setState(() => _error = value.isEmpty ? 'Email Wajib Diisi' : null);
    if (_error != null) return;
    context.push('/otp', extra: value);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return AuthPage(
      children: [
        const SizedBox(height: 8),
        Center(child: Image.asset('assets/images/illustration_email.png', width: 290)),
        const SizedBox(height: 8),
        Text(
          'Masukkan Email Verifikasi',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: p.primaryStrong),
        ),
        const SizedBox(height: 20),
        AppField(label: 'Email', controller: _email, error: _error, keyboardType: TextInputType.emailAddress),
        const SizedBox(height: 18),
        PrimaryButton(label: 'Kirim OTP', onPressed: _send),
      ],
    );
  }
}

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key, required this.email, this.onVerified});

  final String email;
  final VoidCallback? onVerified;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  String _code = '';
  String? _error;

  void _verify() {
    if (_code.length != 6) {
      setState(() => _error = 'Kode OTP belum lengkap');
      return;
    }
    if (widget.onVerified != null) {
      widget.onVerified!();
      return;
    }
    context.push('/register-success');
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return AuthPage(
      children: [
        const SizedBox(height: 8),
        Center(child: Image.asset('assets/images/illustration_otp.png', width: 290)),
        const SizedBox(height: 8),
        Text(
          'Masukkan Kode OTP',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: p.primaryStrong),
        ),
        const SizedBox(height: 4),
        Text(
          'Kode Dikirim Ke Email:\n${widget.email}',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, color: p.textMuted, height: 1.4),
        ),
        const SizedBox(height: 20),
        Center(
          child: OtpInput(
            length: 6,
            onChanged: (value) => setState(() {
              _code = value;
              _error = null;
            }),
          ),
        ),
        if (_error != null) ...[
          const SizedBox(height: 10),
          Text(_error!, textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: p.danger)),
        ],
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Kirim Ulang Kode : ', style: TextStyle(fontSize: 12, color: p.textMuted)),
            LinkText(label: 'Kirim', onPressed: () {}, underline: false),
          ],
        ),
        const SizedBox(height: 16),
        PrimaryButton(label: 'Verifikasi', onPressed: _verify),
      ],
    );
  }
}

class OtpInput extends StatefulWidget {
  const OtpInput({super.key, required this.length, required this.onChanged});

  final int length;
  final ValueChanged<String> onChanged;

  @override
  State<OtpInput> createState() => _OtpInputState();
}

class _OtpInputState extends State<OtpInput> {
  final _controller = TextEditingController();
  final _focus = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final digits = _controller.text.split('');

    return GestureDetector(
      onTap: () => _focus.requestFocus(),
      child: SizedBox(
        width: 40.0 * widget.length + 8.0 * (widget.length - 1),
        height: 52,
        child: Stack(
          children: [
            Row(
              children: [
                for (var i = 0; i < widget.length; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Container(
                    width: 40,
                    height: 52,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: p.surface,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: i < digits.length ? p.primary : p.border),
                    ),
                    child: Text(
                      i < digits.length ? digits[i] : '',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: p.primaryStrong),
                    ),
                  ),
                ],
              ],
            ),
            Positioned.fill(
              child: Opacity(
                opacity: 0,
                child: TextField(
                  controller: _controller,
                  focusNode: _focus,
                  keyboardType: TextInputType.number,
                  maxLength: widget.length,
                  autofocus: true,
                  onChanged: (value) {
                    setState(() {});
                    widget.onChanged(value);
                  },
                  decoration: const InputDecoration(counterText: '', border: InputBorder.none),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key, required this.title, required this.buttonLabel, required this.onPressed});

  final String title;
  final String buttonLabel;
  final void Function(BuildContext context) onPressed;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return Scaffold(
      backgroundColor: p.pageBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 36),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: p.primaryStrong, height: 1.4),
              ),
              const SizedBox(height: 36),
              Icon(Icons.check_circle_outline_rounded, size: 110, color: p.primary),
              const SizedBox(height: 40),
              PrimaryButton(label: buttonLabel, onPressed: () => onPressed(context)),
            ],
          ),
        ),
      ),
    );
  }
}

class RegisterSuccessScreen extends StatelessWidget {
  const RegisterSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SuccessScreen(
      title: 'Selamat Akun Anda\nBerhasil Terdaftar',
      buttonLabel: 'Kembali Ke Login',
      onPressed: (context) => context.go('/login'),
    );
  }
}

class PasswordSuccessScreen extends StatelessWidget {
  const PasswordSuccessScreen({super.key, this.fromProfile = false});

  final bool fromProfile;

  @override
  Widget build(BuildContext context) {
    return SuccessScreen(
      title: 'Password Anda\nBerhasil Di Perbarui',
      buttonLabel: fromProfile ? 'Kembali Ke Profil' : 'Kembali Ke Login',
      onPressed: (context) => context.go(fromProfile ? '/profile' : '/login'),
    );
  }
}

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _email = TextEditingController(text: 'muhammadalhadi2007@gmail.com');
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  void _send() {
    final value = _email.text.trim();
    setState(() => _error = value.isEmpty ? 'Email Wajib Diisi' : null);
    if (_error != null) return;
    context.push('/reset-otp', extra: value);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return Scaffold(
      backgroundColor: p.pageBg,
      body: Column(
        children: [
          const PlainHeader(title: 'Reset Password'),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 40),
                  Text(
                    'Masukkan Email Verifikasi',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: p.primaryStrong),
                  ),
                  const SizedBox(height: 20),
                  AppField(label: 'Email', controller: _email, error: _error, keyboardType: TextInputType.emailAddress),
                  const SizedBox(height: 16),
                  PrimaryButton(label: 'Kirim OTP', onPressed: _send),
                  const SizedBox(height: 18),
                  Center(
                    child: LinkText(
                      label: '← Kembali ke Halaman Masuk',
                      underline: false,
                      onPressed: () => context.go('/login'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ResetOtpScreen extends StatefulWidget {
  const ResetOtpScreen({super.key, this.email = 'muhammadalhadi2007@gmail.com', this.fromProfile = false});

  final String email;
  final bool fromProfile;

  @override
  State<ResetOtpScreen> createState() => _ResetOtpScreenState();
}

class _ResetOtpScreenState extends State<ResetOtpScreen> {
  String _code = '';
  String? _error;

  void _verify() {
    if (_code.length != 5) {
      setState(() => _error = 'Kode OTP belum lengkap');
      return;
    }
    context.push('/new-password', extra: widget.fromProfile);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return Scaffold(
      backgroundColor: p.pageBg,
      body: Column(
        children: [
          const PlainHeader(title: 'Reset Password'),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 40),
                  Text(
                    'Masukkan Kode OTP',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: p.primaryStrong),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Kode Dikirim Ke Email:\n${widget.email}',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: p.textMuted, height: 1.4),
                  ),
                  const SizedBox(height: 18),
                  Center(
                    child: OtpInput(
                      length: 5,
                      onChanged: (value) => setState(() {
                        _code = value;
                        _error = null;
                      }),
                    ),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 10),
                    Text(_error!, textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: p.danger)),
                  ],
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Kirim Ulang Kode : ', style: TextStyle(fontSize: 12, color: p.textMuted)),
                      LinkText(label: 'Kirim', onPressed: () {}, underline: false),
                    ],
                  ),
                  const SizedBox(height: 16),
                  PrimaryButton(label: 'Verifikasi', onPressed: _verify),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key, this.fromProfile = false});

  final bool fromProfile;

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final _password = TextEditingController();
  final _confirmation = TextEditingController();
  String? _passwordError;
  String? _confirmationError;
  bool _hide = true;

  @override
  void dispose() {
    _password.dispose();
    _confirmation.dispose();
    super.dispose();
  }

  void _submit() {
    setState(() {
      _passwordError = _password.text.isEmpty
          ? 'Password Baru Wajib Diisi'
          : (_password.text.length < 6 ? 'Password minimal 6 karakter' : null);
      _confirmationError = _confirmation.text.isEmpty
          ? 'Konfirmasi Password Wajib Diisi'
          : (_confirmation.text != _password.text ? 'Password tidak sama' : null);
    });
    if (_passwordError != null || _confirmationError != null) return;

    context.push('/password-success', extra: widget.fromProfile);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return Scaffold(
      backgroundColor: p.pageBg,
      body: Column(
        children: [
          const PlainHeader(title: 'Reset Password'),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 40),
                  Text(
                    'Masukkan Password Baru Anda',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: p.primaryStrong),
                  ),
                  const SizedBox(height: 24),
                  AppField(
                    label: 'Password Baru',
                    controller: _password,
                    error: _passwordError,
                    obscure: _hide,
                    showObscureToggle: true,
                    onToggleObscure: () => setState(() => _hide = !_hide),
                  ),
                  const SizedBox(height: 14),
                  AppField(
                    label: 'Konfirmasi Password Baru',
                    controller: _confirmation,
                    error: _confirmationError,
                    obscure: _hide,
                  ),
                  const SizedBox(height: 24),
                  PrimaryButton(label: 'Ubah Password', onPressed: _submit),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


