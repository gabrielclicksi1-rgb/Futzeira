import 'package:futzera_app/app/modules/athlete/athlete_page.dart';
import 'package:futzera_app/app/modules/clipboard/clipboard_page.dart';
import 'package:futzera_app/app/modules/club/club_page.dart';
import 'package:futzera_app/app/modules/home/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:futzera_app/app/modules/match/match_page.dart';
import 'package:futzera_app/app/modules/tournament/tournament_page.dart';
import 'package:get/get.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
          return IndexedStack(
            index: controller.tabIndex,
            children: [
              MatchPage(),
              AthletePage(),
              ClubPage(),
              ClipboardPage(),
              TournamentPage(),
            ],
          );
      }),

      bottomNavigationBar: Obx(() {
        return BottomNavigationBar(
          currentIndex: controller.tabIndex,
          onTap: (value) => controller.tabIndex =value,
          items: const [
  BottomNavigationBarItem(
              icon: Icon(Icons.sports_soccer),
              label: 'Partidas',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.badge_outlined),
              label: 'Atleta',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shield_outlined),
              label: 'Clube',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.schema),
              label: 'Prancheta',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.emoji_events_outlined),
              label: 'Torneios',
            ),
          ],
        );
      }),
    );
  }
}

