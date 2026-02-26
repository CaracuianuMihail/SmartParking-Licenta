import 'package:aplicatie_android/features/parking/data/dto/parking_status_dto.dart';
import 'package:aplicatie_android/features/parking/domain/repositories/parking_repository.dart';

class GetParkingStatusUseCase {
  final ParkingRepository repo;
  GetParkingStatusUseCase(this.repo);

  Future<ParkingStatusDto> call() => repo.getTelemetry();
}