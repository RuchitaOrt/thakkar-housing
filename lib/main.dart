import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:thakker_housing/Provider/LocationProvider.dart';
import 'package:thakker_housing/Provider/ResidentialProvider.dart';
import 'package:thakker_housing/Provider/app_provider.dart';
import 'package:thakker_housing/Provider/role_provider.dart';
import 'package:thakker_housing/Utils/UtilityFile.dart';
import 'package:thakker_housing/Utils/commoncolors.dart';
import 'package:thakker_housing/routes/routers.dart';
import 'package:thakker_housing/screens/login_screen.dart';


final RouteObserver<ModalRoute<void>> routeObserver =
    RouteObserver<ModalRoute<void>>();

final GlobalKey<NavigatorState> routeGlobalKey = GlobalKey();
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp() : super();
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.
@override
  void initState() {
    // TODO: implement initState
    super.initState();
     Utility().loadAPIConfig(context);

  }
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ResidentialProvider()),
        ChangeNotifierProvider(create: (_) => LocationProvider()),
        ChangeNotifierProvider<AppProvider>(
          create: (context) => AppProvider(),
        ),
         ChangeNotifierProvider(create: (_) => RoleProvider()),
      ],
      child: MaterialApp(
        navigatorObservers: [routeObserver],
        title: 'THC',
        debugShowCheckedModeBanner: false,
        navigatorKey: routeGlobalKey,
        theme: ThemeData(
          textTheme: GoogleFonts.mulishTextTheme(),
          textSelectionTheme: TextSelectionThemeData(
            selectionColor:
                CommonColors.blue.withOpacity(0.3), // background highlight
            selectionHandleColor: CommonColors.blue, // draggable handle
            cursorColor: CommonColors.blue, // fallback cursor
          ),
        ),
        initialRoute: LoginScreen.route,
        onGenerateRoute: Routers.generateRoute,
      ),
    );
  }
}
