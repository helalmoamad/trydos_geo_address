import 'package:dartz/dartz.dart';
import '../../models/list_countries_from_boundaries_model.dart';
import '../../repositories/geo_address_repository.dart';
import '../../shared/errors/failures.dart';

class GetlistCountriesFromBoundariesProvider {
  final GeoAddressRepository geoAddressRepository;

  GetlistCountriesFromBoundariesProvider(this.geoAddressRepository);

  Future<Either<Failure, ListCountriesFromBoundariesModel>> call() async {
    return await geoAddressRepository.getlistCountriesFromBoundaries();
  }
}
