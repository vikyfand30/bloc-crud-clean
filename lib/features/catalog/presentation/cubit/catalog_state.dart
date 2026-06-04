import 'package:equatable/equatable.dart';

import '../../domain/entities/catalog_item.dart';

enum CatalogStatus { initial, loading, success, failure }

class CatalogState extends Equatable {
  final CatalogStatus status;
  final List<CatalogItem> items;
  final String? errorMessage;

  const CatalogState({
    this.status = CatalogStatus.initial,
    this.items = const [],
    this.errorMessage,
  });

  CatalogState copyWith({
    CatalogStatus? status,
    List<CatalogItem>? items,
    String? errorMessage,
  }) {
    return CatalogState(
      status: status ?? this.status,
      items: items ?? this.items,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, items, errorMessage];
}
