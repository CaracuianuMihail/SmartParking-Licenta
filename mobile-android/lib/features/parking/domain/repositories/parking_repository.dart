import '../../data/dto/parking_status_dto.dart';

abstract class ParkingRepository {
  Future<ParkingStatusDto> getTelemetry();
}