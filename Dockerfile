# Step 1: Use an official Python runtime as a base image
FROM python:3.10-slim

# Step 2: Set the working directory inside the container
WORKDIR /app

# Step 3: Copy the requirements.txt to the container
COPY requirements.txt .

# Step 4: Install the dependencies from requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Step 5: Copy the entire project files into the container
COPY . .

# Step 6: Expose the port FastAPI will run on
EXPOSE 8000

# Step 7: Run FastAPI using Uvicorn (ASGI server)
CMD ["uvicorn", "API.main:app", "--host", "0.0.0.0", "--port", "8000", "--reload"]
