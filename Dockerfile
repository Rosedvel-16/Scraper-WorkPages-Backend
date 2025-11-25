# Usamos Python 3.10 slim (igual que tu config, está bien)
FROM python:3.10-slim

# 1. Instalar Chromium y el Driver (La fórmula que SÍ funciona en Railway)
RUN apt-get update && apt-get install -y \
    chromium \
    chromium-driver \
    libglib2.0-0 \
    libnss3 \
    libfontconfig1 \
    && rm -rf /var/lib/apt/lists/*

# 2. Carpeta de trabajo
WORKDIR /app

# 3. Instalar dependencias
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 4. Copiar código
COPY . .

# 5. Comando de inicio (Mantenemos tu timeout de 120s, ¡buena idea!)
CMD gunicorn --bind 0.0.0.0:$PORT --timeout 120 app:app