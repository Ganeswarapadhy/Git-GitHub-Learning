# Use a slim image to reduce vulnerabilities
FROM python:3.9-slim-buster

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Security: Run as a non-privileged user
RUN useradd -m myuser
USER myuser

EXPOSE 5000
CMD ["python", "app.py"]