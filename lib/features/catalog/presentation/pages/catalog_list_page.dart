import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/catalog_cubit.dart';
import '../cubit/catalog_state.dart';
import 'catalog_form_page.dart';

class CatalogListPage extends StatelessWidget {
  const CatalogListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cubit Catalog CRUD')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CatalogFormPage(
                onSubmit: context.read<CatalogCubit>().addItem,
              ),
            ),
          );
        },
        label: const Text('Tambah'),
        icon: const Icon(Icons.add),
      ),
      body: BlocBuilder<CatalogCubit, CatalogState>(
        builder: (context, state) {
          if (state.status == CatalogStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == CatalogStatus.failure) {
            return Center(child: Text(state.errorMessage ?? 'Terjadi error'));
          }

          if (state.items.isEmpty) {
            return const Center(child: Text('Catalog masih kosong'));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: state.items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = state.items[index];
              return Card(
                child: ListTile(
                  title: Text(item.name),
                  subtitle: Text('${item.description}\nRp ${item.price.toStringAsFixed(0)}'),
                  isThreeLine: true,
                  trailing: Wrap(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CatalogFormPage(
                                item: item,
                                onSubmit: context.read<CatalogCubit>().editItem,
                              ),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => context.read<CatalogCubit>().removeItem(item.id),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
