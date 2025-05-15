import 'package:dartz/dartz.dart';
import '../../models/country_boundary_by_iso_model.dart';
import '../../repositories/geo_address_repository.dart';
import '../../shared/errors/failures.dart';

class GetCountryBoundaryByIsoProvider {
  final GeoAddressRepository geoAddressRepository;

  GetCountryBoundaryByIsoProvider(this.geoAddressRepository);

  Future<Either<Failure, CountryBoundaryByIsoModel>> call({
    required String iso,
  }) async {
    return await geoAddressRepository.getCountryBoundaryByIso(
      iso: iso,
    );
  }
}
