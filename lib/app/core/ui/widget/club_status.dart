import 'package:material_ui/material_ui.dart';

class ActiveClubCard extends StatelessWidget {
  final String badgeUrl;
  final String clubName;
  final String divisionInfo;
  final double overall;
  final int wins;
  final int draws;
  final int losses;
  final double winRate;

  const ActiveClubCard({
    super.key,
    required this.badgeUrl,
    required this.clubName,
    required this.divisionInfo,
    required this.overall,
    required this.wins,
    required this.draws,
    required this.losses,
    required this.winRate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues( alpha: 0.08)),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF142822),
            Color(0xFF11181B),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00E676).withValues( alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _ClubEmblem(imageUrl: badgeUrl),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        CircleAvatar(
                          radius: 4,
                          backgroundColor: Color(0xFF00E676),
                        ),
                        SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            'CLUBE ATIVO',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Color(0xFF00E676),
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      clubName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.4,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      divisionInfo,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white.withValues( alpha: 0.55),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              _OverallBadge(overall: overall),
            ],
          ),
          const SizedBox(height: 16),
          _StatsBar(
            wins: wins,
            draws: draws,
            losses: losses,
            winRate: winRate,
          ),
        ],
      ),
    );
  }
}

class _ClubEmblem extends StatelessWidget {
  final String imageUrl;

  const _ClubEmblem({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      height: 72,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: const Color(0xFF0B1316),
        border: Border.all(color: Colors.white.withValues( alpha: 0.01)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.network(
        imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => const Icon(
          Icons.shield,
          color: Color(0xFF00E676),
          size: 36,
        ),
      ),
    );
  }
}

class _OverallBadge extends StatelessWidget {
  final double overall;

  const _OverallBadge({required this.overall});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        width: 100,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF6D365),
              Color(0xFFD49B1A),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFE5B22A).withValues( alpha: 0.28),
              blurRadius: 16,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'OVERALL',
              style: TextStyle(
                color: Color(0xFF2B1E00),
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.0,
              ),
            ),
            const SizedBox(height: 2),
            Row(
              
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  '$overall',
                  style: const TextStyle(
                    color: Color(0xFF140E00),
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    height: 1.0,
                  ),
                ),
                const SizedBox(width: 1),
                const Text(
                  'OVR',
                  style: TextStyle(
                    color: Color(0xFF2B1E00),
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatsBar extends StatelessWidget {
  final int wins;
  final int draws;
  final int losses;
  final double winRate;

  const _StatsBar({
    required this.wins,
    required this.draws,
    required this.losses,
    required this.winRate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF0C1215),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues( alpha: 0.05)),
      ),
      child: Row(
        children: [
          Expanded(
            child: _StatItem(
              value: '$wins',
              label: 'VITÓRIAS',
              valueColor: const Color(0xFF00E676),
            ),
          ),
          Expanded(
            child: _StatItem(
              value: '$draws',
              label: 'EMPATES',
              valueColor: const Color(0xFFF5B82E),
            ),
          ),
          Expanded(
            child: _StatItem(
              value: '$losses',
              label: 'DERROTAS',
              valueColor: const Color(0xFFFF5252),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
              decoration: BoxDecoration(
                color: Colors.white.withValues( alpha: 0.04),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.white.withValues( alpha: 0.08)),
              ),
              child: _StatItem(
                value: '$winRate%',
                label: 'TAXA VIT.',
                valueColor: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final Color valueColor;

  const _StatItem({
    required this.value,
    required this.label,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: valueColor,
            fontSize: 16,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Colors.white.withValues( alpha: 0.05),
            fontSize: 9.5,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
          ),
        ),
      ],
    );
  }
}