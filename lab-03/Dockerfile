FROM python:3.12-slim

WORKDIR /app
RUN useradd --system app && mkdir /data && chown app /data
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app.py .
USER app

EXPOSE 8080
CMD ["python", "app.py"]
