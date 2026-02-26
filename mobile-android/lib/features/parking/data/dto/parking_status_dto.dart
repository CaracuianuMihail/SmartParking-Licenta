class ParkingStatusDto {
  final int spotId;
  final double? distanceCm;
  final bool? occupied;
  final int servoAngle;
  final String? ts;

  ParkingStatusDto({
    required this.spotId,
    required this.distanceCm,
    required this.occupied,
    required this.servoAngle,
    required this.ts,
  });

  factory ParkingStatusDto.fromJson(Map<String, dynamic> json) {
    double? dist;
    final rawDist = json['distanceCm'];
    if (rawDist is num) dist = rawDist.toDouble();

    return ParkingStatusDto(
      spotId: (json['spotId'] ?? 1) as int,
      distanceCm: dist,
      occupied: json['occupied'] as bool?,
      servoAngle: (json['servoAngle'] ?? 0) as int,
      ts: json['ts']?.toString(),
    );
  }
}