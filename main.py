from fastapi import FastAPI
import random 

app = FastAPI(title="Dummy App12")


@app.get("/health")
def health():
    return {"status": "ok"} 

@app.post("/predict")
def predict(features:dict): 
    score = round(random.random(), 3)
    return {"prediction": score, "label": "attrition" if score > 0.5 else "stay"}
