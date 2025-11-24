# --- Base Python Image ---
FROM python:3.11-slim

# --- Install OS dependencies for Playwright browsers ---
RUN apt-get update && apt-get install -y \
    wget curl unzip \
    libnss3 libnspr4 \
    libatk1.0-0 libatk-bridge2.0-0 \
    libx11-xcb1 libxcomposite1 libxdamage1 \
    libxrandr2 libxss1 libasound2 libxshmfence1 \
    libgbm1 libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# --- Install Python dependencies ---
COPY requirements.txt .
RUN pip install --upgrade pip && pip install -r requirements.txt

# --- Install Playwright and Chromium ---
RUN pip install playwright && playwright install --with-deps chromium

# --- Copy application code ---
COPY . .

EXPOSE 3000

# --- Start FastAPI server with uvicorn ---
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "3000"]
