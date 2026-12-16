import 'package:futzera_app/app/core/ui/app_colors.dart';
import 'package:futzera_app/app/core/ui/app_spacing.dart';
import 'package:futzera_app/app/core/ui/widget/club_status.dart';
import 'package:futzera_app/app/core/ui/widget/container_defaut.dart';
import 'package:futzera_app/app/core/ui/widget/field_label.dart';
import 'package:futzera_app/app/core/ui/widget/home_header.dart';
import 'package:futzera_app/app/core/ui/widget/primary_button.dart';
import 'package:futzera_app/app/modules/club/club_controller.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ClubPage extends GetView<ClubController> {
  const ClubPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Column(
            //mainAxisAlignment: MainAxisAlignment.spaceBetween,
            // crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              HomeHeader(
                topName: 'Club',
                playerName: 'User Name',
                level: 14,
                rating: 84,
                onProfileTap: () {
                  // TODO: navegar para a página de perfil.
                },
              ),
              Padding(
                padding: const EdgeInsets.all(5.0),
                child: Column(
                  children: [
                    SizedBox(height: AppSpacing.md),
                    ActiveClubCard(
                      badgeUrl: 'badgeUrl',
                      clubName: 'Vila Souza',
                      divisionInfo: 'divisionInfo',
                      overall: 100,
                      wins: 100,
                      draws: 0,
                      losses: 0,
                      winRate: 100,
                    ),
                    SizedBox(height: AppSpacing.md),
                    PrimaryButton(
                      widgetfinaly: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 20,
                          horizontal: 5,
                        ),

                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Icon(
                                Icons.social_distance_sharp,
                                color: AppColors.onPrimaryContainer,
                              ),
                            ),
                            Column(
                              children: [
                                Text(
                                  'DESAFIAR OUTRO TIME',
                                  style: GoogleFonts.montserrat(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 16,
                                    letterSpacing: 0.8,
                                    color: AppColors.onPrimaryContainer,
                                  ),
                                ),
                                SizedBox(height: 3),
                                Text(
                                  'Proposta com local, data e racha de quadra',
                                  style: TextStyle(
                                    color: AppColors.onPrimaryContainer,
                                  ),
                                ),
                              ],
                            ),

                            Expanded(
                              child: Icon(
                                Icons.arrow_forward,
                                color: AppColors.onPrimaryContainer,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: AppSpacing.md),
                    FieldLabel(
                      title: 'DESAFIOS RECEBIDOS',
                      colorTrailing: AppColors.goldContainer,
                      trailing: '1 PENDENTE',
                      icon: Icons.notifications_active,
                      sizeIcon: 22,
                      color: AppColors.gold,
                    ),
                    SizedBox(height: AppSpacing.xs),
                    ContainerDefaut(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(18.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 70,
                                    height: 70,

                                    child: DecoratedBox(
                                      decoration: BoxDecoration(
                                        color: AppColors.surfaceBright,
                                        borderRadius: BorderRadius.circular(15),
                                        boxShadow: [
                                          BoxShadow(
                                            color: AppColors.background,
                                            blurRadius: 18,
                                            offset: const Offset(0, 6),
                                          ),
                                        ],
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Image.network(
                                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQZsFH0fyBxlg9-LBwvTWxC4_INqszdFb4-PaUbM-jdJg&s=10',
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: AppSpacing.md),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              'Trovão Azul F.C',
                                              style: GoogleFonts.montserrat(
                                                fontWeight: FontWeight.w700,
                                                fontSize: 20,
                                                letterSpacing: 0.8,
                                                color: AppColors.inverseSurface,
                                              ),
                                            ),

                                            SizedBox(width: AppSpacing.lg),

                                            Expanded(
                                              child: Text(
                                                'OVR 79',
                                                style: TextStyle(
                                                  color: AppColors.cyan,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),

                                        Row(
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                right: 3,
                                              ),
                                              child: Icon(
                                                Icons.edit_calendar_rounded,
                                                color: AppColors.primary,
                                                size: 14,
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                right: 3,
                                              ),
                                              child: Text('Quinta-feira'),
                                            ),
                                            Expanded(
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                  right: 3,
                                                ),
                                                child: Text(
                                                  '21:00',
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: Text(
                                                'Arena Morumbi',
                                                style: const TextStyle(
                                                  color: AppColors.foreground,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                'Taxa de quadra: 50% / 50% (RS 100 por time)',
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),

                              Padding(
                                padding: const EdgeInsets.only(top: 15),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: PrimaryButton(
                                        height: 45,
                                        width: 120,
                                        shadowColor: AppColors.background,
                                        gradientColor: [
                                          AppColors.surfaceBright,
                                          AppColors.surfaceBright,
                                        ],
                                        widgetfinaly: Center(
                                          child: Text(
                                            'Recusar',
                                            style: GoogleFonts.montserrat(
                                              fontWeight: FontWeight.w700,
                                              fontSize: 16,
                                              letterSpacing: 0.8,
                                              color: AppColors.foregroundMuted,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: AppSpacing.xs),

                                    Expanded(
                                      child: PrimaryButton(
                                        height: 45,
                                        width: 120,
                                        shadowColor: AppColors.background,
                                        gradientColor: [
                                          AppColors.surfaceBright,
                                          AppColors.surfaceBright,
                                        ],
                                        widgetfinaly: Center(
                                          child: Text(
                                            'Horário',
                                            style: GoogleFonts.montserrat(
                                              fontWeight: FontWeight.w700,
                                              fontSize: 16,
                                              letterSpacing: 0.8,
                                              color: AppColors.cyan,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: AppSpacing.xs),
                                    Expanded(
                                      child: PrimaryButton(
                                        height: 45,
                                        width: 120,
                                        shadowColor: AppColors.background,
                                        widgetfinaly: Center(
                                          child: Text(
                                            "Aceitar",
                                            style: GoogleFonts.montserrat(
                                              fontWeight: FontWeight.w900,
                                              fontSize: 16,
                                              letterSpacing: 0.8,
                                              color:
                                                  AppColors.onPrimaryContainer,
                                            ),
                                          ),
                                        ),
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

                    SizedBox(height: AppSpacing.lg),

                    FieldLabel(
                      title: 'SEUS TIMES CADASTRADOS',
                      colorTrailing: AppColors.inverseSurface,
                      trailing: '2 de 2 Gratuitos',
                      icon: Icons.people_alt_rounded,
                      sizeIcon: 22,
                      color: AppColors.primaryContainer,
                    ),
                    SizedBox(height: AppSpacing.xs),
                    ContainerDefaut(
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.all(8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  SizedBox(
                                    width: 40,
                                    height: 40,

                                    child: DecoratedBox(
                                      decoration: BoxDecoration(
                                        color: AppColors.background,
                                        borderRadius: BorderRadius.circular(12),
                                        boxShadow: [
                                          BoxShadow(
                                            color: AppColors.background,
                                            blurRadius: 18,
                                            offset: const Offset(0, 6),
                                          ),
                                        ],
                                      ),
                                      child: Icon(
                                        Icons.sports_soccer,
                                        color: AppColors.primary,
                                        size: 25,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: AppSpacing.md),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "NEXUS VOLT FC",
                                            style: GoogleFonts.montserrat(
                                              fontWeight: FontWeight.w700,
                                              fontSize: 20,
                                              letterSpacing: 0.8,
                                              color: AppColors.inverseSurface,
                                            ),
                                          ),
                                          SizedBox(width: AppSpacing.md),
                                          SizedBox(
                                            width: 50,
                                            height: 20,
                                            child: DecoratedBox(
                                              decoration: BoxDecoration(
                                                color: const Color.fromARGB(
                                                  121,
                                                  0,
                                                  109,
                                                  53,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  'ATIVO',
                                                  style: TextStyle(
                                                    color:
                                                        AppColors.primaryStrong,
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w800,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Text('Titular'),
                                          SizedBox(width: AppSpacing.xs),
                                          Text('18 Atletas'),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),

                              Icon(
                                Icons.beenhere,
                                color: AppColors.primaryStrong,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: AppSpacing.lg),
                    FieldLabel(
                      title: 'DIRETORIA & CARGOS',
                      titleFontSize: 15,
                      colorTrailing: AppColors.primaryStrong,
                      trailing: '3 LÍDERES',
                      icon: Icons.shield,
                      sizeIcon: 22,
                      color: AppColors.gold,
                    ),

                    SizedBox(height: AppSpacing.xs),

                    ContainerDefaut(
                      child: Column(
                        children: [
                          SizedBox(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        backgroundImage: NetworkImage(
                                          "https://s2-ge.glbimg.com/QLAVvs21vaT7GJUOdt5ExqY3EIw=/0x0:900x1064/984x0/smart/filters:strip_icc()/i.s3.glbimg.com/v1/AUTH_bc8228b6673f488aa253bbcb03c80ec5/internal_photos/bs/2025/N/h/B5pzusSTClV3AQBWqAyQ/b3776243-7460-49de-9c89-93fabad5379e.jfif",
                                        ),
                                      ),
                                      SizedBox(width: AppSpacing.md),
                                      Column(
                                        children: [
                                          Row(
                                            children: [
                                              Text("Lucas Silva"),
                                              SizedBox(width: AppSpacing.md),
                                              Text('(Você)'),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              Text('PRESIDENTE'),
                                              SizedBox(width: AppSpacing.md),
                                              Text('Capitão'),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  Text("DONO"),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        backgroundImage: NetworkImage(
                                          "https://s2-ge.glbimg.com/QLAVvs21vaT7GJUOdt5ExqY3EIw=/0x0:900x1064/984x0/smart/filters:strip_icc()/i.s3.glbimg.com/v1/AUTH_bc8228b6673f488aa253bbcb03c80ec5/internal_photos/bs/2025/N/h/B5pzusSTClV3AQBWqAyQ/b3776243-7460-49de-9c89-93fabad5379e.jfif",
                                        ),
                                      ),
                                      SizedBox(width: AppSpacing.md),
                                      Column(
                                        children: [
                                          Row(
                                            children: [
                                              Text("Gabriel Oliveira"),
                                              SizedBox(width: AppSpacing.md),
                                              Text('(ele)'),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              Text('Treinador'),
                                              SizedBox(width: AppSpacing.md),
                                              Text('Assistente'),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  Text("TÁTICO"),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: AppSpacing.sm),
                    Stack(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: ContainerDefaut(
                                //shadowColor: AppColors.background,
                                //gradientColor: [const Color.fromARGB(255, 28, 31, 35), const Color.fromARGB(255, 28, 31, 35)],
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 18,
                                    horizontal: 1,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.person_add_alt_1),
                                      SizedBox(width: AppSpacing.sm),
                                      Text('CONVIDAR VIA QR / LINK'),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: AppSpacing.xs),
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                ContainerDefaut(
                                  //shadowColor: AppColors.background,
                                  //gradientColor: [const Color.fromARGB(255, 28, 31, 35),const Color.fromARGB(255, 28, 31, 35)],
                                  child: Padding(
                                    padding: EdgeInsets.all(18),
                                    child: Icon(Icons.pending_actions),
                                  ),
                                ),
                                Positioned(
                                  left: 48,
                                  bottom: 48,
                                  child: Container(
                                    width: 18,
                                    height: 18,
                                    decoration: BoxDecoration(
                                      color: Colors.yellow,
                                      borderRadius: BorderRadius.circular(20.0),
                                    ),
                                    child: Center(
                                      child: Text(
                                        '2',
                                        style: TextStyle(
                                          color: AppColors.background,
                                          fontWeight: FontWeight.w900,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: AppSpacing.sm),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
