import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:videos_con/resources/auth_method.dart';
import 'package:videos_con/screens/app_main_screen.dart';
import 'package:videos_con/screens/home_meeting.dart';
import 'package:videos_con/screens/join_metting.dart';
import 'package:videos_con/screens/login_screen.dart';




void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // Initialize Firebase
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp(
        title: 'Video conferencing',
        debugShowCheckedModeBanner: false,
        theme: ThemeData.light().copyWith(
          scaffoldBackgroundColor: Colors.white,
        ),
        routes: {
          '/login': (context) => const LoginScreen(),
          '/home': (context) => const AppMainScreen(),
          '/meet': (context) => const HomeMeeting(),
          '/join':(context)=>const JoinMetting(),


        },

        home:StreamBuilder(
            stream:AuthMethods().authChanges ,
            builder: (context,snapshot){
              if(snapshot.connectionState==ConnectionState.waiting)
              {
                return const CircularProgressIndicator();
              }
                if(snapshot.hasData)
                  {
                    return AppMainScreen();
                  }
                return LoginScreen();
            }),
      ),
    );
  }
}
