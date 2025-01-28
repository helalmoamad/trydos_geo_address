import 'package:dartz/dartz.dart';
import '../../models/address_list_model.dart';
import '../../repositories/geo_address_repository.dart';
import '../../shared/errors/failures.dart';

class GetTownsListProvider {
  final GeoAddressRepository geoAddressRepository;

  GetTownsListProvider(this.geoAddressRepository);

  Future<Either<Failure, AddressListModel>> call({
    required String country,
    required String provinces,
    required String city,
    required bool isEn,
  }) async {
    return await geoAddressRepository.getTownsList(
      country: country,
      provinces: provinces,
      city: city,
      isEn: isEn,
    );
  }
}
