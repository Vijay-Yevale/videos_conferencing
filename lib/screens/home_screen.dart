import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:videos_con/widgets/main_component.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [

          Material(
            elevation: 5,
            shadowColor: Colors.black12,

            child: Container(
              height: 130,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Color.fromRGBO(233, 233, 233, 0.4549019607843137),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 30, top: 30),
                child: Row(
                  children: [
                    // 🔹 User image
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: NetworkImage(
                            FirebaseAuth.instance.currentUser?.photoURL ??
                                "https://via.placeholder.com/150",
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    const Text(
                      "Home",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),

          // 🔹 Main feature buttons row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              MainComponent(
                icon: FontAwesomeIcons.video,
                color: Colors.orangeAccent,
                name: "Meet",
                onTap: () {
                  Navigator.pushNamed(context, '/meet');
                },
              ),
              MainComponent(
                icon: FontAwesomeIcons.solidSquarePlus,
                color: Colors.blue,
                name: "Join",
                onTap: () {
                  Navigator.pushNamed(context, '/join');

                },
              ),
              MainComponent(
                icon: FontAwesomeIcons.calendarDay,
                color: Colors.purple,
                name: "Schedule",
                onTap: () {},
              ),
              MainComponent(
                icon: FontAwesomeIcons.share,
                color: Colors.green,
                name: "Share",
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}
