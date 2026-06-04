import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/catalog_item.dart';
import '../../domain/usecases/create_catalog_item.dart';
import '../../domain/usecases/delete_catalog_item.dart';
import '../../domain/usecases/get_catalog_items.dart';
import '../../domain/usecases/update_catalog_item.dart';
import 'catalog_state.dart';

class CatalogCubit extends Cubit<CatalogState> {
  final GetCatalogItems getCatalogItems;
  final CreateCatalogItem createCatalogItem;
  final UpdateCatalogItem updateCatalogItem;
  final DeleteCatalogItem deleteCatalogItem;

  CatalogCubit({
    required this.getCatalogItems,
    required this.createCatalogItem,
    required this.updateCatalogItem,
    required this.deleteCatalogItem,
  }) : super(const CatalogState());

  Future<void> loadItems() async {
    emit(state.copyWith(status: CatalogStatus.loading));

    try {
      final items = await getCatalogItems();
      emit(state.copyWith(status: CatalogStatus.success, items: items));
    } catch (e) {
      emit(state.copyWith(status: CatalogStatus.failure, errorMessage: e.toString()));
    }
  }

  Future<void> addItem(CatalogItem item) async {
    await createCatalogItem(item);
    await loadItems();
  }

  Future<void> editItem(CatalogItem item) async {
    await updateCatalogItem(item);
    await loadItems();
  }

  Future<void> removeItem(String id) async {
    await deleteCatalogItem(id);
    await loadItems();
  }
}
