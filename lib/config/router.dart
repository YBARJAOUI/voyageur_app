import 'package:go_router/go_router.dart';
import 'package:voyageur_app/screen/safety_rules_screen.dart';
import 'package:voyageur_app/screen/join_session_screen.dart';
import 'package:voyageur_app/screen/leader_start_screen.dart';
import 'package:voyageur_app/screen/summary_screen.dart';
import 'package:voyageur_app/screen/team_building_screen.dart';
import 'package:voyageur_app/screen/map_overview_screen.dart';
import 'package:voyageur_app/screen/tracking_screen.dart';
import 'package:voyageur_app/screen/location_detail_screen.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'safety',
      builder: (context, state) => const SafetyRulesScreen(),
    ),
    GoRoute(
      path: '/join-session',
      name: 'join-session',
      builder: (context, state) => const JoinSessionScreen(),
    ),
    GoRoute(
      path: '/leader-start',
      name: 'leader-start',
      builder: (context, state) => const LeaderStartScreen(),
    ),
    GoRoute(
      path: '/summary',
      name: 'summary',
      builder: (context, state) => const SummaryScreen(),
    ),
    GoRoute(
      path: '/team-building',
      name: 'team-building',
      builder: (context, state) => const TeamBuildingScreen(),
    ),
    GoRoute(
      path: '/map-overview',
      name: 'map-overview',
      builder: (context, state) => const MapOverviewScreen(),
    ),
    GoRoute(
      path: '/tracking',
      name: 'tracking',
      builder: (context, state) => const TrackingScreen(),
    ),
    GoRoute(
      path: '/location-detail',
      name: 'location-detail',
      builder: (context, state) => const LocationDetailScreen(),
    ),
  ],
);
