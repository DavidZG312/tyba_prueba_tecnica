import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'features/universities/data/repositories/university_repository_impl.dart';
import 'features/universities/domain/usecases/get_universities.dart';
import 'features/universities/presentation/bloc/university_bloc.dart';
import 'features/universities/presentation/bloc/university_bloc_state.dart';
import 'features/universities/presentation/pages/university_list_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Inyección de dependencias
    final httpClient = http.Client();
    final repository = UniversityRepositoryImpl(client: httpClient);
    final getUniversities = GetUniversities(repository);

    return BlocProvider(
      create: (context) =>
          UniversityBloc(getUniversities: getUniversities)
            ..add(FetchUniversities()),
      child: MaterialApp(
        title: 'Listado de universidades de Tyba',
        debugShowCheckedModeBanner: false,
        home: const UniversityListPage(),
      ),
    );
  }
}
