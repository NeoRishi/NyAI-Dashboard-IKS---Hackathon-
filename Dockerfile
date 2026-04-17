FROM python:3.11-slim

WORKDIR /app

# Copy backend
COPY backend/ .

# Ensure local packages (e.g. nyai/) are importable
ENV PYTHONPATH=/app

# Install Python deps
RUN pip install --no-cache-dir -r requirements.txt

# Set PYTHONPATH so Python can resolve the local `nyai` package at /app/nyai/
ENV PYTHONPATH=/app

# Expose port
EXPOSE 8000

# Run
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
