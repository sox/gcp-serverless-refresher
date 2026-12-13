FROM python:3.13-slim

# Set working directory
WORKDIR /app

# Set Python environment variables and add virtualenv to PATH
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PATH="/opt/venv/bin:$PATH"

# Copy requirements and install dependencies into /opt/venv
COPY requirements.txt requirements.txt
RUN python3 -m venv /opt/venv && \
    pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# Copy application source code and entrypoint
COPY ./src /app/
COPY entrypoint.sh /app/entrypoint.sh

# Ensure entrypoint is executable
RUN chmod +x /app/entrypoint.sh

CMD ["./entrypoint.sh"]
