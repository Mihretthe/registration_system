import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:registration_system/features/applications/presentation/bloc/application_bloc.dart';
import 'package:registration_system/features/applications/presentation/bloc/application_event.dart';
import 'package:registration_system/features/applications/presentation/bloc/application_state.dart';
import 'package:registration_system/features/authentucation/presentation/bloc/authentication_bloc.dart';
import 'package:registration_system/features/authentucation/presentation/bloc/authentication_event.dart';
import 'package:registration_system/features/authentucation/presentation/bloc/authentication_state.dart';
import 'package:registration_system/features/authentucation/presentation/pages/login_page.dart';
import 'package:registration_system/features/applications/presentation/pages/application_details_page.dart';
import 'package:registration_system/features/applications/presentation/pages/create_application_page.dart';

class CollegeApplicationsListPage extends StatefulWidget {
  const CollegeApplicationsListPage({Key? key}) : super(key: key);

  @override
  _CollegeApplicationsListPageState createState() => _CollegeApplicationsListPageState();
}

class _CollegeApplicationsListPageState extends State<CollegeApplicationsListPage> {
  static const Color primaryBlue = Color(0xFF1565C0);
  static const Color lightBlue = Color(0xFF42A5F5);
  static const Color backgroundColor = Color(0xFFF8FAFC);
  static const Color cardColor = Colors.white;
  static const Color textPrimary = Color(0xFF1A202C);
  static const Color textSecondary = Color(0xFF4A5568);

  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    // Load only applications created by this college
    context.read<ApplicationBloc>().add(LoadApplications());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(
          _currentIndex == 0 ? 'My Applications' : 'Create Application',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: primaryBlue,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [primaryBlue, lightBlue],
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () {
              context.read<AuthenticationBloc>().add(LogoutEvent());
            },
          ),
        ],
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<AuthenticationBloc, AuthenticationState>(
            listener: (context, state) {
              if (state is AuthenticationInitial) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                  (route) => false,
                );
              }
            },
          ),
        ],
        child: IndexedStack(
          index: _currentIndex,
          children: [
            _buildApplicationsList(),
            _buildCreateApplication(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedItemColor: primaryBlue,
        unselectedItemColor: textSecondary,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: 'My Applications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add),
            label: 'Create New',
          ),
        ],
      ),
    );
  }

  Widget _buildApplicationsList() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [backgroundColor, Colors.white],
        ),
      ),
      child: BlocBuilder<ApplicationBloc, ApplicationState>(
        builder: (context, state) {
          if (state is ApplicationLoading) {
            return const Center(
              child: CircularProgressIndicator(color: primaryBlue),
            );
          } else if (state is ApplicationError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64, color: Colors.red.shade400),
                  const SizedBox(height: 16),
                  Text(
                    'Error: ${state.message}',
                    style: TextStyle(color: Colors.red.shade600, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<ApplicationBloc>().add(LoadApplications());
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: primaryBlue),
                    child: const Text('Retry', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            );
          } else if (state is ApplicationsLoaded) {
            // Get the current user's UID
            final user = FirebaseAuth.instance.currentUser;
            if (user == null) {
              print('No authenticated user found in UI');
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 64, color: Colors.red.shade400),
                    const SizedBox(height: 16),
                    Text(
                      'No authenticated user found',
                      style: TextStyle(color: Colors.red.shade600, fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            }

            // Filter applications by the logged-in user's UID
            final myApplications = state.applications
                .where((app) => app.collegeId == user.uid)
                .toList();
            print('UI: Filtered ${myApplications.length} applications for collegeId: ${user.uid}');

            if (myApplications.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.assignment_outlined, size: 64, color: Colors.grey.shade400),
                    const SizedBox(height: 16),
                    Text(
                      'No Applications Created',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Create your first application using the + tab',
                      style: TextStyle(color: textSecondary),
                    ),
                  ],
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                context.read<ApplicationBloc>().add(LoadApplications());
              },
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: myApplications.length,
                itemBuilder: (context, index) {
                  final application = myApplications[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    elevation: 4,
                    shadowColor: Colors.black.withOpacity(0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ApplicationDetailsPage(
                              applicationId: application.id,
                            ),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: primaryBlue.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    Icons.assignment,
                                    color: primaryBlue,
                                    size: 24,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        application.title,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: textPrimary,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Fee: \$${application.fee}',
                                        style: TextStyle(
                                          color: primaryBlue,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              application.description,
                              style: TextStyle(
                                color: textSecondary,
                                fontSize: 14,
                                height: 1.4,
                              ),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Icon(Icons.schedule, size: 16, color: textSecondary),
                                const SizedBox(width: 4),
                                Text(
                                  'Deadline: ${application.deadline.day}/${application.deadline.month}/${application.deadline.year}',
                                  style: TextStyle(
                                    color: textSecondary,
                                    fontSize: 12,
                                  ),
                                ),
                                const Spacer(),
                                Icon(Icons.people, size: 16, color: textSecondary),
                                const SizedBox(width: 4),
                                Text(
                                  'Max: ${application.maxApplicants}',
                                  style: TextStyle(
                                    color: textSecondary,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildCreateApplication() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_circle_outline, size: 64, color: primaryBlue),
            const SizedBox(height: 16),
            Text(
              'Create New Application',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Tap the button below to create a new application',
              style: TextStyle(color: textSecondary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CreateApplicationPage()),
                );
              },
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text(
                'Create Application',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryBlue,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}