import 'package:dartz/dartz.dart';
import '../../models/country_model.dart';
import '../../repositories/geo_address_repository.dart';
import '../../shared/errors/failures.dart';

class GetCountriesListProvider {
  final GeoAddressRepository geoAddressRepository;

  GetCountriesListProvider(this.geoAddressRepository);

  Future<Either<Failure, CountryModel>> call({
    required bool isEn,
  }) async {
    return await geoAddressRepository.getCountriesList(isEn: isEn);
  }
}
