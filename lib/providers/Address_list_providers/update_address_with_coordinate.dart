import 'package:dartz/dartz.dart';
import 'package:geo_address_app/models/update_address_model.dart';
import 'package:geo_address_app/repositories/geo_address_repository.dart';
import '../../shared/errors/failures.dart';

class UpdateAddressWithCoordinateProvider {
  final GeoAddressRepository getAddressByTextProvider;

  UpdateAddressWithCoordinateProvider(this.getAddressByTextProvider);

  Future<Either<Failure, UpdateAddressModel>> call({
    required List<UpdateAddressBody> updateAddressBody,
    required bool isEn,
  }) async {
    return await getAddressByTextProvider.updateAddressWithCoordinates(
        updateAddressBody: updateAddressBody, isEn: isEn);
  }
}
