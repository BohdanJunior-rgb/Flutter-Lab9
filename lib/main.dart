import 'dart:convert';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

// Головний віджет застосунку
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Лабораторна робота №9',

      theme: ThemeData(
        brightness: Brightness.dark,

        scaffoldBackgroundColor: const Color(0xFF111827),

        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),

        // Оформлення полів введення
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF1F2937),
          prefixIconColor: Colors.deepPurpleAccent,

          labelStyle: const TextStyle(
            color: Colors.white70,
          ),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(
              color: Colors.white24,
            ),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(
              color: Colors.deepPurpleAccent,
              width: 2,
            ),
          ),

          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(
              color: Colors.redAccent,
              width: 2,
            ),
          ),

          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(
              color: Colors.redAccent,
              width: 2,
            ),
          ),

          errorStyle: const TextStyle(
            color: Colors.redAccent,
            fontSize: 13,
          ),

          errorMaxLines: 2,
        ),

        // Оформлення основних кнопок
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF7C3AED),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 55),

            textStyle: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
        ),

        // Оформлення кнопок із рамкою
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 55),

            side: const BorderSide(
              color: Colors.deepPurpleAccent,
              width: 1.5,
            ),

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
        ),

        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: const Color(0xFFC4B5FD),
          ),
        ),
      ),

      home: const AuthScreen(mode: AuthMode.login),
    );
  }
}

// Типи екранів
enum AuthMode {
  login,
  register,
  reset,
}

// Зображення логотипа
final logoBytes = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAACAAAAAgCAMAAABEpIrGAAAABlBMVEUAAAD///+l2Z/dAAAAAXRSTlMAQObYZgAAAFNJREFUOMvt0bsBACAIA9Fk/6Utle8tICUvFhHpj0xucpOb3OQmN7mnttFr3eSlb/ZcuLhqvH0ye+jc+bts/VkPfhPzB5OHBJwHDyjtCWlPaJ/ODz9TANkKONakAAAAAElFTkSuQmCC',
);

// Stateful віджет для роботи з формами
class AuthScreen extends StatefulWidget {
  final AuthMode mode;

  const AuthScreen({
    super.key,
    required this.mode,
  });

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {

  // Ключ для керування станом форми
  final _formKey = GlobalKey<FormState>();

  bool hidePassword = true;
  bool submitted = false;

  bool get isLogin => widget.mode == AuthMode.login;
  bool get isRegister => widget.mode == AuthMode.register;
  bool get isReset => widget.mode == AuthMode.reset;

  String get title {
    if (isRegister) return 'Реєстрація';
    if (isReset) return 'Відновлення пароля';
    return 'Авторизація';
  }

  String get buttonTitle {
    if (isRegister) return 'Зареєструватися';
    if (isReset) return 'Відновити пароль';
    return 'Увійти';
  }

  // Валідація імені
  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Введіть ім’я користувача';
    }

    return null;
  }

  // Валідація електронної пошти
  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Введіть електронну пошту';
    }

    final email = value.trim();

    final emailRegex = RegExp(
      r'^[^\s@]+@[^\s@]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(email)) {
      return 'Некоректний формат email';
    }

    return null;
  }

  // Валідація пароля
  String? validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Введіть пароль';
    }

    if (value.length < 7) {
      return 'Пароль має містити мінімум 7 символів';
    }

    return null;
  }

  // Перевірка всієї форми
  void submitForm() {
    FocusScope.of(context).unfocus();

    setState(() {
      submitted = true;
    });

    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Успішно!'),

          content: const Text(
            'Усі дані введено правильно. '
                'Валідацію форми пройдено.',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  // Перехід між екранами
  void openScreen(AuthMode mode) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AuthScreen(mode: mode),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(25),

            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 420,
              ),

              // Форма для введення даних
              child: Form(
                key: _formKey,

                autovalidateMode: submitted
                    ? AutovalidateMode.onUserInteraction
                    : AutovalidateMode.disabled,

                child: Column(
                  children: [

                    // Логотип
                    Container(
                      width: 85,
                      height: 85,
                      padding: const EdgeInsets.all(22),

                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF7C3AED),
                            Color(0xFF4F46E5),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(25),
                      ),

                      child: Image.memory(logoBytes),
                    ),

                    const SizedBox(height: 20),

                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      isRegister
                          ? 'Створіть новий обліковий запис'
                          : isReset
                          ? 'Введіть email для відновлення доступу'
                          : 'Введіть дані для входу',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white60,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Поле імені
                    if (isRegister) ...[
                      TextFormField(
                        validator: validateName,

                        decoration: const InputDecoration(
                          labelText: 'Ім’я користувача',
                          prefixIcon: Icon(Icons.person),
                        ),
                      ),

                      const SizedBox(height: 18),
                    ],

                    // Поле електронної пошти
                    TextFormField(
                      validator: validateEmail,
                      keyboardType: TextInputType.emailAddress,

                      decoration: const InputDecoration(
                        labelText: 'Електронна пошта',
                        prefixIcon: Icon(Icons.email),
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Поле пароля
                    if (!isReset) ...[
                      TextFormField(
                        validator: validatePassword,
                        obscureText: hidePassword,
                        autocorrect: false,
                        enableSuggestions: false,

                        decoration: InputDecoration(
                          labelText: 'Пароль',

                          prefixIcon: const Icon(Icons.lock),

                          suffixIcon: IconButton(
                            icon: Icon(
                              hidePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),

                            onPressed: () {
                              setState(() {
                                hidePassword = !hidePassword;
                              });
                            },
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),
                    ],

                    // Кнопка підтвердження
                    ElevatedButton(
                      onPressed: submitForm,
                      child: Text(buttonTitle),
                    ),

                    const SizedBox(height: 15),

                    if (isLogin) ...[
                      OutlinedButton(
                        onPressed: () {
                          openScreen(AuthMode.register);
                        },

                        child: const Text(
                          'Створити акаунт',
                        ),
                      ),

                      const SizedBox(height: 10),

                      TextButton(
                        onPressed: () {
                          openScreen(AuthMode.reset);
                        },

                        child: const Text(
                          'Забули пароль?',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ] else ...[
                      OutlinedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },

                        child: const Text(
                          'Повернутися до входу',
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}