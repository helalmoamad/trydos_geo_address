import 'package:dartz/dartz.dart';
import '../../models/address_list_model.dart';
import '../../repositories/geo_address_repository.dart';
import '../../shared/errors/failures.dart';

class GetProvincesListProvider {
  final GeoAddressRepository geoAddressRepository;

  GetProvincesListProvider(this.geoAddressRepository);

  Future<Either<Failure, AddressListModel>> call({
    required String country,
    required bool isEn,
  }) async {
    return await geoAddressRepository.getProvincesList(
        country: country, isEn: isEn);
  }
}
