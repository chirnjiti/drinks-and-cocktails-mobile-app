import 'package:drinks_and_cocktails_mobile_app/modules/data/data_sources/categories_api.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/entities/drink_details.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/repository/drink_details_repo.dart';

class DrinkRepositoryImpl implements DrinkRepository {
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
