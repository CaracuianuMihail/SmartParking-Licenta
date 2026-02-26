import datetime
import jwt
from werkzeug.security import generate_password_hash, check_password_hash
from models.user import User
from extensions import db
from flask import current_app

def register_user(email: str, password: str, confirm: str):
    email = (email or "").strip().lower()
    if not email or not password:
        return (False, "Email și parolă sunt obligatorii.", 400)
    if password != confirm:
        return (False, "Parolele nu coincid.", 400)
    if User.query.filter_by(email=email).first():
        return (False, "Email-ul este deja folosit.", 409)

    user = User(email=email, password_hash=generate_password_hash(password))
    db.session.add(user)
    db.session.commit()
    return (True, "Cont creat cu succes.", 200)

def login_user(email: str, password: str):
    email = (email or "").strip().lower()
    if not email or not password:
        return (False, None, "Email și parolă sunt obligatorii.", 400)

    user = User.query.filter_by(email=email).first()
    if not user or not check_password_hash(user.password_hash, password):
        return (False, None, "Email sau parolă incorectă.", 401)

    token = create_token(user.id, user.email)
    return (True, token, "OK", 200)

def create_token(user_id: int, email: str):
    payload = {
        "sub": user_id,
        "email": email,
        "exp": datetime.datetime.utcnow() + datetime.timedelta(hours=24),
    }
    return jwt.encode(payload, current_app.config["SECRET_KEY"], algorithm="HS256")