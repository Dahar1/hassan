# Use Python base image
FROM python:3.11-slim

# Set work directory inside container
WORKDIR /app

# Install dependencies
COPY requirements.txt /app/
RUN pip install --no-cache-dir -r requirements.txt

# Copy all project files
COPY . /app/

# Run Django development server
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]
