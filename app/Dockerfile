# Use a lightweight Python base image
FROM python:3.11-slim

# Set application directory
WORKDIR /app

# Configure Python for container environments
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# Install dependencies first for better Docker cache reuse
COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

# Set application version
ARG APP_VERSION=1.0.0
ENV APP_VERSION=${APP_VERSION}

# Create a non-root user
RUN useradd --create-home appuser

# Copy application source code
COPY --chown=appuser:appuser app.py .

# Run as non-root user
USER appuser

EXPOSE 5000

CMD ["python", "app.py"]
