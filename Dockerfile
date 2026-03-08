# Use the slim version of 3.11 for a smaller, faster image
FROM python:3.11-slim

# Set the working directory
WORKDIR /app

# Copy only the requirements first (this speeds up Docker builds)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of your code
COPY . .

EXPOSE 5000

# Use a list format for CMD for better signal handling
CMD ["python", "app.py"]