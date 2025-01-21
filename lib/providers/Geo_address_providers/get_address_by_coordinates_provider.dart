import 'package:dartz/dartz.dart';
import '../../models/address_model.dart';
import '../../repositories/geo_address_repository.dart';
import '../../shared/errors/failures.dart';

class GetAddressByCoordinatesProvider {
  final GeoAddressRepository geoAddressRepository;

  GetAddressByCoordinatesProvider(this.geoAddressRepository);

  Future<Either<Failure, AddressModel>> call({
    required CoordinatesModel coordinates,
  }) async {
    return await geoAddressRepository.getAddressByCoordinates(
        coordinates: coordinates);
  }
}
