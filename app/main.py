from fastapi import FastAPI

app = FastAPI(title="AI381 Lab 4 API", version="1.0.0")


@app.get("/")
def root():
    return {"service": "AI381 Lab 4 API", "message": "Terraform local deployment demo"}


@app.get("/health")
def health():
    return {"status": "ok"}
