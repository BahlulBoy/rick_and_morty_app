import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreenView extends StatefulWidget {
  const HomeScreenView({super.key, required this.navigationState});

  final StatefulNavigationShell navigationState;

  @override
  State<HomeScreenView> createState() => _HomeScreenViewState();
}

class _HomeScreenViewState extends State<HomeScreenView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Rick and Morty's Character",
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: widget.navigationState,
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.rate_review),
            label: "Rated Character",
          ),
        ],
        currentIndex: widget.navigationState.currentIndex,
        onTap: (index) {
          widget.navigationState.goBranch(
            index,
            initialLocation: index == widget.navigationState.currentIndex,
          );
        },
      ),
    );
  }
}
