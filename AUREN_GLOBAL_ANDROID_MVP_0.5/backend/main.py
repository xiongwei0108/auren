from fastapi import FastAPI

app = FastAPI(title="AUREN API", version="0.1.0")

@app.get("/health")
def health():
    return {"status": "ok", "service": "auren-api"}

@app.get("/api/v1/status")
def status():
    return {
        "app": "AUREN",
        "stage": "starter",
        "live_news": False,
        "live_market_data": False,
        "trade_execution": False,
    }
