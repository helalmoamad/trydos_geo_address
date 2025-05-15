import 'package:dartz/dartz.dart';
import '../../models/store_country_boundary_model.dart';
import '../../repositories/geo_address_repository.dart';
import '../../shared/errors/failures.dart';

class StoreCountryBoundaryProvider {
  final GeoAddressRepository geoAddressRepository;

  StoreCountryBoundaryProvider(this.geoAddressRepository);

  Future<Either<Failure, StoreCountryBoundaryResModel>> call({
    required StoreCountryBoundaryModel boundaryData,
  }) async {
    return await geoAddressRepository.storeCountryBoundary(
        boundaryData: boundaryData);
  }
}
