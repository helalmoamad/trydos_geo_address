import 'package:dartz/dartz.dart';
import '../../models/address_list_model.dart';
import '../../repositories/geo_address_repository.dart';
import '../../shared/errors/failures.dart';

class GetCountriesListProvider {
  final GeoAddressRepository geoAddressRepository;

  GetCountriesListProvider(this.geoAddressRepository);

  Future<Either<Failure, AddressListModel>> call({
    required bool isEn,
  }) async {
    return await geoAddressRepository.getCountriesList(isEn: isEn);
  }
}
