import 'package:aplicatie_android/features/parking/data/datasources/parking_remote_data_source.dart';
import 'package:aplicatie_android/features/parking/data/dto/parking_status_dto.dart';
import 'package:aplicatie_android/features/parking/domain/repositories/parking_repository.dart';

class ParkingRepositoryImpl implements ParkingRepository {
  final ParkingRemoteDataSource _remote;
  ParkingRepositoryImpl(this._remote);

  @override
  Future<ParkingStatusDto> getTelemetry() => _remote.getTelemetry();
}