

import 'package:drinks_and_cocktails_mobile_app/modules/data/data_sources/categories_data_sources.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/entities/drink_details_entity.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/repository/drink_details_repo.dart';

class DrinkRepositoryImpl extends DrinkRepository {
  final CategoryRemoteDataSource remote;
  DrinkRepositoryImpl(this.remote);

  @override
  Future<DrinkDetailEntity> getDrinkDetail(String id) async {
    try {
      return await remote.getDrinkDetail(id);
    } catch (e) {
      throw Exception("Repository error: $e");
    }
  }
}
