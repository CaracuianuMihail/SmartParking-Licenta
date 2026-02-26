from flask import Blueprint, request, jsonify

iot_bp = Blueprint("iot", __name__)

last_state = {
    "spotId": 1,
    "distanceCm": None,
    "occupied": None,
    "servoAngle": 0,
    "ts": None
}

current_command = 0

@iot_bp.get("/ping")
def ping():
    return jsonify(ok=True, msg="pong")

@iot_bp.post("/command")
def set_command():
    global current_command
    data = request.get_json(silent=True) or {}
    current_command = int(data.get("open", 0))
    return jsonify(ok=True, open=current_command)

@iot_bp.get("/command")
def get_command():
    return jsonify(open=current_command)

@iot_bp.post("/telemetry")
def telemetry():
    global last_state
    data = request.get_json(silent=True) or {}
    last_state.update(data)
    print("TELEMETRY:", data)
    return jsonify(ok=True)

@iot_bp.get("/telemetry")
def telemetry_get():
    return jsonify(last_state)