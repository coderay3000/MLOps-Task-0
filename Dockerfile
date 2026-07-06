# Suggested base image by the evaluation criteria
FROM python:3.9-slim

WORKDIR /app

# Install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy required pipeline files into the container
COPY run.py .
COPY config.yaml .
COPY data.csv .

# Evaluation execution command
CMD ["python", "run.py", "--input", "data.csv", "--config", "config.yaml", "--output", "metrics.json", "--log-file", "run.log"]