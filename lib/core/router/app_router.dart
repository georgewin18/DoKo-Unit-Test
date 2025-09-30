import 'package:app/features/focus-mode/data/models/focus_timer_model.dart';
import 'package:app/features/focus-mode/presentation/pages/add_focus_mode.dart';
import 'package:app/features/focus-mode/presentation/pages/edit_focus_mode.dart';
import 'package:app/features/focus-mode/presentation/pages/focus_mode_page.dart';
import 'package:app/features/focus-mode/presentation/pages/focus_mode_timer_page.dart';
import 'package:app/features/task-group/data/models/task_group_model.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:app/injections.dart';
import 'package:app/features/auth/presentation/manager/auth_notifier.dart';
import 'package:app/core/router/shell_page.dart';
import 'package:app/features/task/data/models/task_model.dart';

import 'package:app/features/auth/presentation/pages/signin_page.dart';
import 'package:app/features/auth/presentation/pages/signup_page.dart';
import 'package:app/features/auth/presentation/pages/splash_screen.dart';
import 'package:app/features/auth/presentation/pages/onboarding_screen.dart';

import 'package:app/features/home/presentation/pages/home_page.dart';

import 'package:app/features/task-group/presentation/pages/add_group_page.dart';
import 'package:app/features/task-group/presentation/pages/detail_group_page.dart';
import 'package:app/features/task-group/presentation/pages/edit_group_page.dart';
import 'package:app/features/task-group/presentation/pages/task_group_page.dart';

import 'package:app/features/profile/presentation/pages/change_password_page.dart';
import 'package:app/features/profile/presentation/pages/edit_profile_page.dart';
import 'package:app/features/profile/presentation/pages/profile_page.dart';

import 'package:app/features/invitation/presentation/pages/notification_page.dart';

import 'package:app/features/task/presentation/pages/add_task_page.dart';
import 'package:app/features/task/presentation/pages/edit_task_page.dart';

final GoRouter router = GoRouter(
    refreshListenable: getIt<AuthNotifier>(),

    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),

      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),

      GoRoute(
        path: '/sign-in',
        builder: (context, state) => const SignInPage(),
      ),

      GoRoute(
        path: '/sign-up',
        builder: (context, state) => const SignUpPage(),
      ),

      ShellRoute(
        builder: (context, state, child) {
          return ShellPage(child: child);
        },
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomePage(),
          ),

          GoRoute(
            path: '/groups',
            builder: (context, state) => const TaskGroupPage(),
          ),

          GoRoute(
            path: '/focus-mode',
            builder: (context, state) => const FocusModePage(),
          ),

          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfilePage(),
          ),
        ],
      ),

      GoRoute(
        path: '/groups/:groupId',
        builder: (context, state) {
          final group = state.extra as TaskGroup;
          return DetailGroupPage(
            group: group
          );
        },
        routes: [
          GoRoute(
              path: 'add-task',
              builder: (context, state) {
                final groupId = int.parse(state.pathParameters['groupId']!);
                return AddTaskPage(taskGroupId: groupId);
              }
          ),

          GoRoute(
            path: 'edit-task/:taskId',
            builder: (context, state) {
              final taskId = int.parse(state.pathParameters['taskId']!);
              final groupId = int.parse(state.pathParameters['groupId']!);
              final task = state.extra as Task;

              if (task.id != taskId) {
                return Scaffold(body: Center(child: Text('Error: Task ID mismatch')));
              }

              return EditTaskPage(task: task, taskGroupId: groupId);
            }
          ),

          GoRoute(
            path: 'edit-group',
            builder: (context, state) {
              final groupId = int.parse(state.pathParameters['groupId']!);
              return EditGroupPage(groupId: groupId);
            },
          )
        ]
      ),

      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationPage(),
      ),

      GoRoute(
        path: '/edit-profile',
        builder: (context, state) => const EditProfilePage(),
      ),

      GoRoute(
        path: '/change-password',
        builder: (context, state) => const ChangePasswordPage(),
      ),

      GoRoute(
        path: '/create-group',
        builder: (context, state) => const AddGroupPage(),
      ),

      GoRoute(
        path: '/add-focus',
        builder: (context, state) => FocusForm(),
      ),

      GoRoute(
        path: '/edit-focus/:timerId',
        builder: (context, state) {
          final timer = state.extra as FocusTimer;
          return EditFocusForm(timer: timer);
        },
      ),

      GoRoute(
        path: '/focus-timer/:focusModeTitle',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return FocusModeTimerPage(
            focusModeTitle: extra['focusModeTitle'] as String,
            focusDuration: extra['focusDuration'] as int,
            breakDuration: extra['breakDuration'] as int,
            totalSections: extra['totalSections'] as int,
          );
        }
      )
    ]
);