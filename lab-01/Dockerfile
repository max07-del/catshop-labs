FROM python:3.12.16 AS build
RUN python -m venv /opt/venv
ENV PATH=/opt/venv/bin:$PATH
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

FROM python:3.12.16-slim
WORKDIR /app
RUN useradd --system --uid 10001 app && mkdir /data && chown app /data
COPY --from=build /opt/venv /opt/venv
ENV PATH=/opt/venv/bin:$PATH PYTHONUNBUFFERED=1
COPY app.py .
USER app
EXPOSE 8080
CMD ["python", "app.py"]
