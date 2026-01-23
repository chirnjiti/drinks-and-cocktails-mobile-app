
import 'package:drinks_and_cocktails_mobile_app/modules/domain/entities/drink_details_entity.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/repository/drink_details_repo.dart';

class GetDrinkDetailUseCase {
  final DrinkRepository repo;
  GetDrinkDetailUseCase(this.repo);

  Future<DrinkDetailEntity> call(String id) async {
    try {
      return await repo.getDrinkDetail(id);
    } catch (e) {
      throw Exception("UseCase error: $e");
    }
  }
}
