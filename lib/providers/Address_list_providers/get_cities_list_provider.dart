import 'package:dartz/dartz.dart';
import '../../models/address_list_model.dart';
import '../../repositories/geo_address_repository.dart';
import '../../shared/errors/failures.dart';

class GetCitiesListProvider {
  final GeoAddressRepository geoAddressRepository;

  GetCitiesListProvider(this.geoAddressRepository);

  Future<Either<Failure, AddressListModel>> call({
    required String country,
    required String provinces,
    required bool isEn,
  }) async {
    return await geoAddressRepository.getCitiesList(
      country: country,
      provinces: provinces,
      isEn: isEn,
    );
  }
}
