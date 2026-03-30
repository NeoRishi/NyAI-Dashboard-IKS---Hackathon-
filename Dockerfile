FROM python:3.11-slim

WORKDIR /app

# Copy backend
COPY backend/ .

# Install Python deps from requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Ensure the local nyai package is importable from /app
ENV PYTHONPATH=/app

# Expose port
EXPOSE 8000

# Run
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
