

# Stage 1: obfuscate the code
FROM python:3.11-slim AS builder
WORKDIR /src
RUN pip install --no-cache-dir pyarmor
COPY main.py .
RUN pyarmor gen -O /out main.py

# Stage 2: runtime image
FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
#This has been changed from COPY . . to this one: 
COPY --from=builder /out .
EXPOSE 8000
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]