import 'package:dartz/dartz.dart';
import 'package:geo_address_app/models/update_address_model.dart';
import 'package:geo_address_app/repositories/geo_address_repository.dart';

import '../../shared/errors/failures.dart';

class DeleteAddressByCoordinateProvider {
  final GeoAddressRepository getAddressByTextProvider;

  DeleteAddressByCoordinateProvider(this.getAddressByTextProvider);

  Future<Either<Failure, UpdateAddressModel>> call({
    required List<UpdateCoordinates> deleteAddressBody,
    required bool isEn,
  }) async {
    return await getAddressByTextProvider.deleteAddressbyCoordinates(
        deleteAddressBody: deleteAddressBody, isEn: isEn);
  }
}
