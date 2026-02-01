import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/university_bloc.dart';
import '../bloc/university_bloc_state.dart';
import '../widgets/university_card.dart';
import 'university_detail_page.dart';

class UniversityListPage extends StatefulWidget {
  const UniversityListPage({super.key});

  @override
  State<UniversityListPage> createState() => _UniversityListPageState();
}

class _UniversityListPageState extends State<UniversityListPage> {
  static const double _scrollThreshold = 0.9; // 90% para cargar más
  static const int _gridCrossAxisCount = 2;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  // Infinite scroll: carga más datos cuando el usuario está al 90% del final
  void _onScroll() {
    if (_isBottom) {
      context.read<UniversityBloc>().add(LoadMoreUniversities());
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * _scrollThreshold);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Universidades'),
        actions: [
          BlocBuilder<UniversityBloc, UniversityState>(
            builder: (context, state) {
              return IconButton(
                icon: Icon(
                  state.isGridView ? Icons.view_list : Icons.grid_view,
                ),
                onPressed: () {
                  context.read<UniversityBloc>().add(ToggleLayout());
                },
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<UniversityBloc, UniversityState>(
        builder: (context, state) {
          if (state.status == UniversityStatus.loading &&
              state.displayedUniversities.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == UniversityStatus.error) {
            return Center(
              child: Text(
                state.errorMessage ?? 'Error al cargar las universidades',
              ),
            );
          }

          if (state.displayedUniversities.isEmpty) {
            return const Center(child: Text('No se encontraron universidades'));
          }

          return state.isGridView
              ? GridView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: _gridCrossAxisCount,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.8,
                  ),
                  itemCount: state.displayedUniversities.length,
                  itemBuilder: (context, index) {
                    final university = state.displayedUniversities[index];
                    return UniversityCard(
                      university: university,
                      isGrid: true,
                      onTap: () => _navigateToDetail(context, index),
                    );
                  },
                )
              : ListView.builder(
                  controller: _scrollController,
                  itemCount: state.displayedUniversities.length,
                  itemBuilder: (context, index) {
                    final university = state.displayedUniversities[index];
                    return UniversityCard(
                      university: university,
                      isGrid: false,
                      onTap: () => _navigateToDetail(context, index),
                    );
                  },
                );
        },
      ),
    );
  }

  void _navigateToDetail(BuildContext context, int index) {
    final university = context
        .read<UniversityBloc>()
        .state
        .displayedUniversities[index];
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => UniversityDetailPage(university: university),
      ),
    );
  }
}
