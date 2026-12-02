import 'package:flutter/material.dart';

import '../app_theme.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.cream,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                children: [
                  // Eventora logo
                  Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      color: AppTheme.burgundy,
                      borderRadius: BorderRadius.circular(26),
                    ),
                    child: const Icon(
                      Icons.celebration_outlined,
                      color: AppTheme.gold,
                      size: 48,
                    ),
                  ),

                  const SizedBox(height: 22),

                  const Text(
                    'EVENTORA',
                    style: TextStyle(
                      color: AppTheme.burgundy,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 6,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'PLAN • ORGANIZE • CELEBRATE',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppTheme.grey,
                      fontSize: 11,
                      letterSpacing: 2,
                    ),
                  ),

                  const SizedBox(height: 36),

                  // Welcome banner
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppTheme.burgundy, AppTheme.darkBurgundy],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 115,
                          height: 115,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppTheme.gold,
                              width: 1.5,
                            ),
                          ),
                          child: const Icon(
                            Icons.event_available_outlined,
                            color: AppTheme.gold,
                            size: 58,
                          ),
                        ),

                        const SizedBox(height: 26),

                        const Text(
                          'Make Every Event\nExtraordinary.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 27,
                            fontWeight: FontWeight.bold,
                            height: 1.3,
                          ),
                        ),

                        const SizedBox(height: 14),

                        const Text(
                          'Every detail. Every moment.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppTheme.gold,
                            fontSize: 14,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  const Text(
                    'Welcome to Eventora',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppTheme.darkBurgundy,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Organise, manage and personalise your '
                    'event services effortlessly, all in one place.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppTheme.grey,
                      fontSize: 15,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // New user account button
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(context, '/signup');
                    },
                    icon: const Icon(Icons.person_add_outlined),
                    label: const Text('New User Account'),
                  ),

                  const SizedBox(height: 14),

                  // Login button
                  OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(context, '/login');
                    },
                    icon: const Icon(Icons.login_rounded),
                    label: const Text('Login'),
                  ),

                  const SizedBox(height: 36),

                  const Text(
                    'EVENTORA • EVENT SERVICE MANAGEMENT',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppTheme.grey,
                      fontSize: 10,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
