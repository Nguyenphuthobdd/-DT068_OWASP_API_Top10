from datetime import datetime, timedelta

from apis.auth.schemas import Token
from apis.auth.utils import authenticate_user, create_access_token
from db.session import get_db
from fastapi import APIRouter, Depends, HTTPException, Request, status
from fastapi.security import OAuth2PasswordRequestForm
from rate_limiting import limiter
from sqlalchemy.orm import Session
from typing_extensions import Annotated

ACCESS_TOKEN_EXPIRE_MINUTES = 30
MAX_FAILED_ATTEMPTS = 5
LOCKOUT_MINUTES = 15

# username -> [failed login count, lock expiration time]
_failed_attempts = {}


def _check_lockout(username: str):
    entry = _failed_attempts.get(username)
    if entry and entry[1] is not None and datetime.now() < entry[1]:
        raise HTTPException(
            status_code=429,
            detail="Too many failed login attempts. Try again later.",
        )


def _record_failed_attempt(username: str):
    count, _ = _failed_attempts.get(username, [0, None])
    count += 1
    locked_until = None
    if count >= MAX_FAILED_ATTEMPTS:
        locked_until = datetime.now() + timedelta(minutes=LOCKOUT_MINUTES)
    _failed_attempts[username] = [count, locked_until]


def _clear_failed_attempts(username: str):
    _failed_attempts.pop(username, None)

router = APIRouter()


@router.post("/token")
@limiter.limit("5/minute")
async def get_token(
    request: Request,
    form_data: Annotated[OAuth2PasswordRequestForm, Depends()],
    db: Session = Depends(get_db),
) -> Token:
    _check_lockout(form_data.username)
    user = authenticate_user(db, form_data.username, form_data.password)
    if not user:
        _record_failed_attempt(form_data.username)
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Incorrect username or password",
            headers={"WWW-Authenticate": "Bearer"},
        )
    _clear_failed_attempts(form_data.username)
    access_token_expires = timedelta(minutes=ACCESS_TOKEN_EXPIRE_MINUTES)
    access_token = create_access_token(
        data={"sub": user.username}, expires_delta=access_token_expires
    )
    return Token(access_token=access_token, token_type="bearer")
