FROM python:3.14-slim

WORKDIR /home/user/mlops-python-ambiente
COPY . .
RUN pip install poetry && \
    poetry config virtualenvs.create false && \
    poetry install --no-interaction --no-root

CMD ["python", "main.py"]