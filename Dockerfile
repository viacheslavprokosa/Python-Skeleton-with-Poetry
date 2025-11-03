# Use official Python runtime as parent image
FROM python:3.14-slim AS base


# Install system deps needed for building some packages (adjust if needed)
RUN apt-get update && apt-get install -y --no-install-recommends \
build-essential \
curl \
&& rm -rf /var/lib/apt/lists/*


# Create app user for non-root runtime
RUN useradd --create-home appuser
WORKDIR /app


# Copy only lock & pyproject for dependency install layer caching
COPY pyproject.toml poetry.lock* /app/


# Install Poetry
RUN curl -sSL https://install.python-poetry.org | python3 - \
&& mv $HOME/.local/bin/poetry /usr/local/bin/poetry


# Install dependencies (no dev)
RUN poetry config virtualenvs.create false \
&& poetry install --no-interaction --no-ansi --without dev --no-root


# Copy application code
COPY src/ /app/src/


# Set PYTHONPATH to allow running module
ENV PYTHONPATH=/app/src


# Create logs folder
RUN mkdir -p /app/logs && chown -R appuser:appuser /app
USER appuser


CMD ["python", "-m", "project.main"]