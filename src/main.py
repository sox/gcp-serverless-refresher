import os
from dotenv import load_dotenv
from fastapi import FastAPI

load_dotenv()
app = FastAPI()

mode = os.getenv("MODE")
@app.get("/")
def home_page():
    return {"message": "Hello, World!", "mode": mode}
