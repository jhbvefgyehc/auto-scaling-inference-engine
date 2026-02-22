from fastapi import FastAPI
from transformers import pipeline

app = FastAPI()

classifier = pipeline("sentiment-analysis")

@app.get("/")
def home():
    return {"message": "API is running"}

@app.post("/predict")
def predict(text: str):
    result = classifier(text)
    return result