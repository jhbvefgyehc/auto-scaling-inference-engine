FROM python:3.9

WORKDIR /app

COPY . .

RUN pip install fastapi uvicorn transformers && \
    pip install torch --index-url https://download.pytorch.org/whl/cpu

CMD ["python", "-m", "uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]