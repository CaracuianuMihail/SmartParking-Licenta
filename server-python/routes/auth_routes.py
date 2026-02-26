from flask import Blueprint, request, jsonify
from services.auth_service import register_user, login_user

auth_bp = Blueprint("auth", __name__, url_prefix="/auth")

@auth_bp.post("/register")
def register():
    data = request.get_json(silent=True) or {}
    ok, msg, code = register_user(
        data.get("email"),
        data.get("password"),
        data.get("confirm_password") or data.get("confirmPassword"),
    )
    return jsonify(ok=ok, message=msg), code

@auth_bp.post("/login")
def login():
    data = request.get_json(silent=True) or {}
    ok, token, msg, code = login_user(data.get("email"), data.get("password"))
    if not ok:
        return jsonify(ok=False, message=msg), code
    return jsonify(ok=True, access_token=token, token_type="bearer"), 200