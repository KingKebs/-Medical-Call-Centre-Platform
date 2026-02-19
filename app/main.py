from fastapi import FastAPI

app = FastAPI(title="Medical Call Centre Platform")

@app.get("/")
def read_root():
    return {"message": "Medical Call Centre Platform API", "status": "running"}

@app.get("/health")
def health_check():
    return {"status": "healthy"}
