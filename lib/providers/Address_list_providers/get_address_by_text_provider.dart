import 'package:dartz/dartz.dart';
import 'package:geo_address_app/models/get_address_by_text_model.dart';
import 'package:geo_address_app/repositories/geo_address_repository.dart';

import '../../shared/errors/failures.dart';

class GetAddressByTextProvider {
  final GeoAddressRepository getAddressByTextProvider;

  GetAddressByTextProvider(this.getAddressByTextProvider);

  Future<Either<Failure, GetAddressByTextModel>> call({
    required String query,
    required List<String>? offset,
    required bool isEn,
  }) async {
    return await getAddressByTextProvider.getAddressByText(
        offset: offset, query: query, isEn: isEn);
  }
}
