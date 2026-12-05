FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY honeypot_mariadb.py .
RUN mkdir -p /app/logs

EXPOSE 9999

CMD ["python", "-u", "honeypot_mariadb.py"]
