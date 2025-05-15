import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:geo_address_app/models/get_address_by_text_model.dart';
import 'package:geo_address_app/models/update_address_model.dart';
import '../models/address_list_model.dart';
import '../models/address_model.dart';
import '../models/country_boundary_by_iso_model.dart';
import '../models/country_model.dart';
import '../models/list_countries_from_boundaries_model.dart';
import '../models/store_country_boundary_model.dart';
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

  Future<Either<Failure, CountryModel>> getCountriesList({
    required bool isEn,
  }) async {
    return RepoNetworkRequest.makeNetworkRequest<CountryModel>(
      networkInfo: networkInfo,
      request: () => geoAddressApiService.getCountriesList(
        isEn: isEn,
      ),
    );
  }

  Future<Either<Failure, UpdateAddressModel>> updateAddressWithCoordinates({
    required bool isEn,
    required List<UpdateAddressBody> updateAddressBody,
  }) async {
    return RepoNetworkRequest.makeNetworkRequest<UpdateAddressModel>(
        networkInfo: networkInfo,
        request: () => geoAddressApiService.updateAddressWithCoordinates(
            updateAddressBody: updateAddressBody));
  }

  Future<Either<Failure, UpdateAddressModel>> deleteAddressbyCoordinates({
    required bool isEn,
    required List<UpdateCoordinates> deleteAddressBody,
  }) async {
    return RepoNetworkRequest.makeNetworkRequest<UpdateAddressModel>(
        networkInfo: networkInfo,
        request: () => geoAddressApiService.deleteAddressbyCoordinates(
            deleteAddressBody: deleteAddressBody));
  }

  Future<Either<Failure, GetAddressByTextModel>> getAddressByText({
    required bool isEn,
    required String query,
    required List<String>? offset,
  }) async {
    return RepoNetworkRequest.makeNetworkRequest<GetAddressByTextModel>(
      networkInfo: networkInfo,
      isClientCloseFailure: true,
      request: () =>
          geoAddressApiService.getAddressByText(query: query, offset: offset),
    );
  }

  Future<Either<Failure, AddressListModel>> getProvincesList({
    required String country,
    required bool isEn,
  }) async {
    return RepoNetworkRequest.makeNetworkRequest<AddressListModel>(
      networkInfo: networkInfo,
      request: () => geoAddressApiService.getProvincesList(
        country: country,
        isEn: isEn,
      ),
    );
  }

  Future<Either<Failure, AddressListModel>> getCitiesList({
    required String country,
    required String provinces,
    required bool isEn,
  }) async {
    return RepoNetworkRequest.makeNetworkRequest<AddressListModel>(
      networkInfo: networkInfo,
      request: () => geoAddressApiService.getCitiesList(
        country: country,
        provinces: provinces,
        isEn: isEn,
      ),
    );
  }

  Future<Either<Failure, AddressListModel>> getTownsList({
    required String country,
    required String provinces,
    required String city,
    required bool isEn,
  }) async {
    return RepoNetworkRequest.makeNetworkRequest<AddressListModel>(
      networkInfo: networkInfo,
      request: () => geoAddressApiService.getTownsList(
        country: country,
        provinces: provinces,
        city: city,
        isEn: isEn,
      ),
    );
  }

  Future<Either<Failure, StoreCountryBoundaryResModel>> storeCountryBoundary({
    required StoreCountryBoundaryModel boundaryData,
  }) async {
    return RepoNetworkRequest.makeNetworkRequest<StoreCountryBoundaryResModel>(
      networkInfo: networkInfo,
      request: () => geoAddressApiService.storeCountryBoundary(
        boundaryData: boundaryData,
      ),
    );
  }

  Future<Either<Failure, CountryBoundaryByIsoModel>> getCountryBoundaryByIso({
    required String iso,
  }) async {
    return RepoNetworkRequest.makeNetworkRequest<CountryBoundaryByIsoModel>(
      networkInfo: networkInfo,
      request: () => geoAddressApiService.getCountryBoundaryByIso(
        iso: iso,
      ),
    );
  }

  Future<Either<Failure, ListCountriesFromBoundariesModel>>
      getlistCountriesFromBoundaries() async {
    return RepoNetworkRequest.makeNetworkRequest<
        ListCountriesFromBoundariesModel>(
      networkInfo: networkInfo,
      request: () => geoAddressApiService.getlistCountriesFromBoundaries(),
    );
  }
}
