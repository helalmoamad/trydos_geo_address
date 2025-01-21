import 'package:dartz/dartz.dart';
import '../../models/store_geo_address.dart';
import '../../repositories/geo_address_repository.dart';
import '../../shared/errors/failures.dart';

class StoreCoordinatesProvider {
  final GeoAddressRepository geoAddressRepository;

  StoreCoordinatesProvider(this.geoAddressRepository);

  Future<Either<Failure, StoreGeoResponseModel>> call({
    required StoreGeoModel address,
  }) async {
    return await geoAddressRepository.postStoreCoordinates(address: address);
  }
}
