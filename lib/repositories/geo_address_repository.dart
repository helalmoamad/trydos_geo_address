import 'dart:async';
import 'package:dartz/dartz.dart';
import '../models/address_model.dart';
import '../models/store_geo_address.dart';
import '../services/networking/geo_address_api_service.dart';
import '../shared/errors/failures.dart';
import '../shared/network_info/network_info.dart';
import 'repo_network_request.dart';

class GeoAddressRepository {
  final GeoAddressApiService geoAddressApiService;
  final NetworkInfo networkInfo;

  GeoAddressRepository({
    required this.geoAddressApiService,
    required this.networkInfo,
  });

  Future<Either<Failure, StoreGeoResponseModel>> postStoreCoordinates({
    required StoreGeoModel address,
  }) async {
    return RepoNetworkRequest.makeNetworkRequest<StoreGeoResponseModel>(
      networkInfo: networkInfo,
      request: () =>
          geoAddressApiService.postStoreCoordinates(address: address),
    );
  }

  Future<Either<Failure, AddressModel>> getAddressByCoordinates({
    required CoordinatesModel coordinates,
  }) async {
    return RepoNetworkRequest.makeNetworkRequest<AddressModel>(
      networkInfo: networkInfo,
      request: () => geoAddressApiService.getAddressByCoordinates(
          coordinates: coordinates),
    );
  }
}
