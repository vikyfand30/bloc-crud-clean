import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/catalog/data/repositories/catalog_repository_impl.dart';
import 'features/catalog/domain/usecases/create_catalog_item.dart';
import 'features/catalog/domain/usecases/delete_catalog_item.dart';
import 'features/catalog/domain/usecases/get_catalog_items.dart';
import 'features/catalog/domain/usecases/update_catalog_item.dart';
import 'features/catalog/presentation/cubit/catalog_cubit.dart';
import 'features/catalog/presentation/pages/catalog_list_page.dart';

void main() {
  final repository = CatalogRepositoryImpl();

  runApp(
    BlocProvider(
      create: (_) => CatalogCubit(
        getCatalogItems: GetCatalogItems(repository),
        createCatalogItem: CreateCatalogItem(repository),
        updateCatalogItem: UpdateCatalogItem(repository),
        deleteCatalogItem: DeleteCatalogItem(repository),
      )..loadItems(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cubit Catalog CRUD',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.green),
      home: const CatalogListPage(),
    );
  }
}
