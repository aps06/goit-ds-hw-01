FROM python:3.11.2-slim

WORKDIR /app

COPY pyproject.toml poetry.lock* ./

RUN pip install poetry

RUN poetry install --no-root

COPY . .

CMD ["poetry", "run", "python", "main.py"]
