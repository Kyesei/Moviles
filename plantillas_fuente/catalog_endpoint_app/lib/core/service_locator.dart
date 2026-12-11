// PLANTILLA DE ESTUDIO: catalog_endpoint_app/lib/core/service_locator.dart
// Función: Registra las instancias y relaciones entre API, DAO, repositorios, casos de uso y ViewModels.
// Referencia para comparar: Ejemplos: superhero/lib/core/service_locator.dart y book_app/lib/core/service_locator.dart.
// Qué adaptar: Cuando crees una nueva dependencia, regístrala aquí con el mismo patrón de las existentes.

import 'package:catalog_endpoint_app/features/home/application/get_items_use_case.dart';
import 'package:catalog_endpoint_app/features/home/domain/item_repository.dart';
import 'package:catalog_endpoint_app/features/home/infrastructure/item_repository_impl.dart';
import 'package:catalog_endpoint_app/features/home/infrastructure/remote/item_api.dart';
import 'package:catalog_endpoint_app/features/home/presentation/home_view_model.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  // Sigue el mismo patrón de registro que el service_locator del ejemplo.
  getIt.registerLazySingleton<ItemApi>(() => ItemApi());
  getIt.registerLazySingleton<ItemRepository>(
    () => ItemRepositoryImpl(api: getIt<ItemApi>()),
  );
  getIt.registerLazySingleton<GetItemsUseCase>(
    () => GetItemsUseCase(repository: getIt<ItemRepository>()),
  );
  getIt.registerFactory<HomeViewModel>(
    () => HomeViewModel(getItems: getIt<GetItemsUseCase>()),
  );
}
