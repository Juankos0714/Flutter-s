from fastapi import FastAPI, APIRouter
from typing import List, Optional
from pydantic import BaseModel
from datetime import datetime

app = FastAPI(title="FlowFi API")

class Expense(BaseModel):
    id: Optional[str] = None
    amount: float
    category: str
    date: datetime
    description: Optional[str] = None

class Recommendation(BaseModel):
    title: str
    message: str
    action: str

@app.get("/")
async def root():
    return {"message": "Welcome to FlowFi API"}

# Auth routes (Placeholders)
@app.post("/auth/login")
async def login(data: dict):
    return {"token": "dummy_jwt_token", "user": {"email": data.get("email"), "name": "User"}}

# Expenses routes
@app.get("/expenses", response_model=List[Expense])
async def get_expenses():
    return []

@app.post("/expenses", response_model=Expense)
async def create_expense(expense: Expense):
    # Logic to save to DB
    return expense

# Summary
@app.get("/summary")
async def get_summary():
    return {
        "total": 1250.50,
        "by_category": {
            "food": 450.0,
            "transport": 150.0,
            "rent": 650.50
        }
    }

# Insights rule engine
@app.get("/insights", response_model=List[Recommendation])
async def get_recommendations(user_id: str = "123"):
    # This would normally query the database
    # Simulated data for Rule 1: High dining out
    dining_out = 450.0
    total_spent = 1250.50
    
    insights = []
    
    if dining_out > (total_spent * 0.3):
        insights.append(Recommendation(
            title="Alerta de Restaurantes",
            message="Has gastado el 35% de tu presupuesto en comer fuera. Cocinar en casa hoy ahorraría aprox. $20.",
            action="Ver detalles de ahorro"
        ))
        
    # Rule 2: Good saving trend
    insights.append(Recommendation(
        title="¡Eres un crack!",
        message="Este mes vas gastando un 10% menos que el anterior. Sigue así.",
        action="Ver proyección"
    ))
    
    return insights

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
