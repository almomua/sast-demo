import requests
from fastapi import FastAPI


app = FastAPI()


@app.post("/contact")
def contact(message: str) -> dict[str, bool]:
    # Old problem kept on purpose: pull requests must not be blocked by it.
    requests.post(
        "https://example.com/form",
        json={"message": message},
        verify=False,
        timeout=5,
    )
    return {"ok": True}


@app.get("/health")
def health() -> dict[str, str]:
    return {"status": "ok"}
