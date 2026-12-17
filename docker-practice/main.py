from fastapi import FastAPI

app = FastAPI()

@app.get("/")
def read_root():
    return {"status": "ok", "message": "Production FastAPI in Multi-stage Docker! Deployed via GitHub Actions CI/CD!"}

