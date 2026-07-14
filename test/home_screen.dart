import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskflow_api/core/constants/app_constants.dart';
import 'package:taskflow_api/screens/home/home_viewmodel.dart';
import 'package:taskflow_api/widgets/empty_state.dart';
import 'package:taskflow_api/widgets/error_display.dart';
import 'package:taskflow_api/widgets/loading_indicator.dart';
import 'package:taskflow_api/widgets/user_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Use addPostFrameCallback to ensure the context is available
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final viewModel = Provider.of<HomeViewModel>(context, listen: false);
      if (viewModel.state == ViewState.idle) {
        viewModel.fetchUsers();
      }
    });
    _searchController.addListener(() {
      Provider.of<HomeViewModel>(context, listen: false)
          .searchUsers(_searchController.text);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          Expanded(
            child: Consumer<HomeViewModel>(
              builder: (context, viewModel, child) {
                switch (viewModel.state) {
                  case ViewState.loading:
                    return const LoadingIndicator();
                  case ViewState.error:
                    return ErrorDisplay(
                      message: viewModel.errorMessage,
                      onRetry: () => viewModel.fetchUsers(),
                    );
                  case ViewState.success:
                    if (viewModel.filteredUsers.isEmpty) {
                      return const EmptyState(
                        message: 'No users found matching your search.',
                        icon: Icons.person_search_outlined,
                      );
                    }
                    return RefreshIndicator(
                      onRefresh: () => viewModel.fetchUsers(),
                      child: ListView.builder(
                        itemCount: viewModel.filteredUsers.length,
                        itemBuilder: (context, index) {
                          final user = viewModel.filteredUsers[index];
                          return UserCard(user: user);
                        },
                      ),
                    );
                  default:
                    return const SizedBox.shrink();
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search by name, username, or email...',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
        ),
      ),
    );
  }
}