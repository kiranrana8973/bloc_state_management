import 'package:bloc_state_management/pages/bottom_pages/arithmetic_page.dart';
import 'package:bloc_state_management/pages/bottom_pages/employee_details_page.dart';
import 'package:bloc_state_management/pages/bottom_pages/simple_interest_page.dart';
import 'package:bloc_state_management/pages/bottom_pages/student_details_page.dart';
import 'package:bloc_state_management/view_model/arithmetic_viewmodel.dart';
import 'package:bloc_state_management/view_model/student_viewmodel.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

// GET_IT : service locator : dependecy injection

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentIndex = 0;

  final _pages = <Widget>[
    // ArithmeticPage(),
    BlocProvider(
      create: (context) => ArithmeticViewmodel(),
      child: ArithmeticPage(),
    ),
    BlocProvider(
      create: (context) => StudentViewModel(),
      child: StudentDetailsPage(),
    ),
    const SimpleInterestPage(),
    EmployeeDetailsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (i) => setState(() => _currentIndex = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.calculate_outlined),
            selectedIcon: Icon(Icons.calculate),
            label: 'Arithmetic',
          ),
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            selectedIcon: Icon(Icons.school),
            label: 'Students',
          ),
          NavigationDestination(
            icon: Icon(Icons.percent_outlined),
            selectedIcon: Icon(Icons.percent),
            label: 'Interest',
          ),
          NavigationDestination(
            icon: Icon(Icons.badge_outlined),
            selectedIcon: Icon(Icons.badge),
            label: 'Employees',
          ),
        ],
      ),
    );
  }
}
