# app/main.py

from fastapi import FastAPI

app = FastAPI(title="Sample Python API")


@app.get("/health")
def health_check():
    return {"status": "ok"}


@app.get("/users/{user_id}")
def get_user(user_id: int):
    return {
        "user_id": user_id,
        "name": "Sample User"
    }
