// lib/domain/repositories/drink_repository.dart



import 'package:drinks_and_cocktails_mobile_app/modules/domain/entities/drink_details_entity.dart';

abstract class DrinkRepository {
  Future<DrinkDetailEntity> getDrinkDetail(String id);
}
