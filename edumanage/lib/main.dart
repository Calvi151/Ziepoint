import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'viewmodels/siswa_viewmodel.dart';
import 'view/splash_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SiswaViewModel()),
      ],
      child: MaterialApp(
        title: 'Edumanage',
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.light,
          scaffoldBackgroundColor: const Color(0xFFF9F9F9),
          colorScheme: const ColorScheme.light(
            primary: Color(0xFF6200EE),
            secondary: Color(0xFF5B5E68),
            tertiary: Color(0xFF00443E),
            surface: Color(0xFFFFFFFF),
            error: Color(0xFFBA1A1A),
            onPrimary: Color(0xFFFFFFFF),
            onSecondary: Color(0xFFFFFFFF),
            onSurface: Color(0xFF1A1C1C),
            onError: Color(0xFFFFFFFF),
          ),
          textTheme: GoogleFonts.interTextTheme(
            ThemeData.light().textTheme,
          ),
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.white,
            elevation: 0,
            titleTextStyle: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF6200EE),
            ),
            iconTheme: const IconThemeData(color: Color(0xFF494456)),
          ),
        ),
        home: SplashView(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
