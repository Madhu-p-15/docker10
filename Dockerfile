FROM python:3.11-slim
WORKDIR /app
COPY first.py .
CMD ["python", "first.py"]
