import 'package:authentification_app/screens/admin_page.dart';
import 'package:authentification_app/screens/UpdateDte.dart';
import 'package:authentification_app/screens/affaire.dart';
import 'package:authentification_app/screens/affairedpreg.dart';
import 'package:authentification_app/screens/affairedte.dart';
import 'package:authentification_app/screens/auth_cotroller.dart';
import 'package:authentification_app/screens/bienvenue.dart';
import 'package:authentification_app/screens/charts.dart';
import 'package:authentification_app/screens/creer_AAO.dart';
import 'package:authentification_app/screens/creer_aff_dte.dart';
import 'package:authentification_app/screens/creer_aff_hta.dart';
import 'package:authentification_app/screens/creer_affaire.dart';
import 'package:authentification_app/screens/creer_ch_tr.dart';
import 'package:authentification_app/screens/creer_contrat.dart';
import 'package:authentification_app/screens/creer_dossier.dart';
import 'package:authentification_app/screens/creer_fiche.dart';
import 'package:authentification_app/screens/deet_page.dart';
import 'package:authentification_app/screens/dfc_page.dart';
import 'package:authentification_app/screens/district_page.dart';
import 'package:authentification_app/screens/dpreg_page.dart';
import 'package:authentification_app/screens/dte_page.dart';
import 'package:authentification_app/screens/forgot_password.dart';
import 'package:authentification_app/screens/historiquedam.dart';
import 'package:authentification_app/screens/historiquedfc.dart';
import 'package:authentification_app/screens/historiquedis.dart';
import 'package:authentification_app/screens/historiquedpreg.dart';
import 'package:authentification_app/screens/historiquedte.dart';
import 'package:authentification_app/screens/login_page.dart';
import 'package:authentification_app/screens/signup_page.dart';
import 'package:authentification_app/screens/theme_provider.dart';
import 'package:authentification_app/screens/user_page.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:provider/provider.dart';
import 'screens/welcome_page.dart';
import 'screens/dam_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:provider/provider.dart';
import 'package:authentification_app/screens/theme_provider.dart';
 // Ensure this file exists


  void main() async {
  WidgetsFlutterBinding.ensureInitialized();


  await Firebase.initializeApp(
     options: DefaultFirebaseOptions.currentPlatform,
  );
  Get.lazyPut(() => AuthController()); //  Initializes only when used
  runApp(ChangeNotifierProvider(
    create: (_) => ThemeProvider(),
    child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
       builder: (context, child) {
    return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      removeBottom: true,
      removeLeft: true,
      removeRight: true,
      child: child!,
    );
  },
      title: 'Gestion du programe propre',
      themeMode: themeProvider.themeMode,
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.orange,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.orange,
      ),
  //    home: const RegisterPage(),
  initialRoute: 'login_page',
      routes: {
        WelcomePage.pageRoute  :(context) => WelcomePage(),
        SignUpPage.pageRoute   :(context) => SignUpPage(),
        LoginPage.pageRoute :(context) => LoginPage(),
        DamPage.pageRoute :(context) => DamPage(),
        CreerAffaire.pageRoute : (context) => CreerAffaire(),
        CreerAffDte.pageRoute : (context) => CreerAffDte(),
        CreerFiche.pageRoute : (context) => CreerFiche(),
        DpregPage.pageRoute : (context) => DpregPage(),
        CreerAffHta.pageRoute : (context) => CreerAffHta(),
        DeetPage.pageRoute : (context) => DeetPage(),
        CreerChTr.pageRoute : (context) => CreerChTr(),
        CreerAao.pageRoute : (context) => CreerAao(),
        CreerContrat.pageRoute : (context) => CreerContrat(),
        DfcPage.pageRoute : (context) => DfcPage(),
        CreerDossierPaiement.pageRoute : (context) => CreerDossierPaiement(),
        ForgotPasswordPage.pageRoute: (context) => ForgotPasswordPage(),
        DtePage.pageRoute: (context) => DtePage(),
        AdminPage.pageRoute: (context) => AdminPage(),
        DistrictPage.pageRoute: (context) => DistrictPage(),
        BienvenuePage.pageRoute: (context) => BienvenuePage(),
        UserPage.pageroute: (context) => UserPage(),
        HistoriquePage.pageRoute: (context) => HistoriquePage(),
        HistoriquedtePage.pageRoute: (context) => HistoriquedtePage(),
        HistoriquedpregPage.pageRoute: (context) => HistoriquedpregPage(),
        HistoriquedfcPage.pageRoute: (context) => HistoriquedfcPage(),
        HistoriquedamPage.pageRoute: (context) => HistoriquedamPage(),
        AffairePage.pageRoute: (context) => AffairePage(),
        Affairedte.pageRoute: (context) => Affairedte(),
        Affairedpreg.pageRoute: (context) => Affairedpreg(),
        
        

        
      },
    );
  }
}

