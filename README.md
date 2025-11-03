```markdown
# Python Skeleton with Poetry

A **base skeleton for Python projects using Poetry**.  
Provides a **reusable structure**, with linting, formatting, and testing built in.

---

## 📁 Project Structure

project/
├── src/
│   └── project/
├── tests/
│   └── example_test.py
├── pyproject.toml
├── Makefile
├── .env
├── .gitignore
└── README.md

- **`src/`** — main Python package  
# Python Skeleton with Poetry

A **base skeleton for Python projects using Poetry**.
Provides a **reusable structure**, with linting, formatting, and testing built in.

---

## 📁 Project Structure

project/
├── src/
│   └── project/
├── tests/
│   └── example_test.py
├── pyproject.toml
├── Makefile
├── .env
├── .gitignore
└── README.md

- **`src/`** — main Python package
- **`tests/`** — pytest test files
- **`pyproject.toml`** — Poetry configuration & dependencies
- **`Makefile`** — common tasks: format, lint, test, clean, help
- **`.env`** — environment variables for local development

---

## ⚡ Quickstart

1. Install dependencies:

```bash
poetry install
# Python Skeleton with Poetry

A **base skeleton for Python projects using Poetry**.
Provides a **reusable structure**, with linting, formatting, and testing built in.

---

## 📁 Project Structure

project/
├── src/
│   └── project/
├── tests/
│   └── example_test.py
├── pyproject.toml
├── Makefile
├── .env
├── .gitignore
└── README.md

- **`src/`** — main Python package
- **`tests/`** — pytest test files
- **`pyproject.toml`** — Poetry configuration & dependencies
- **`Makefile`** — common tasks: format, lint, test, clean, help
- **`.env`** — environment variables for local development

---

## ⚡ Quickstart

1. Install dependencies:

```bash
poetry install
```

1. (Optional) Activate Poetry shell:

```bash
poetry shell
```

---

## 🛠 Makefile Commands

| Command       | Description                              |
| ------------- | ---------------------------------------- |
| `make all`    | Format, lint, and run tests (default)    |
| `make format` | Format Python code in `src/` using Black |
| `make lint`   | Lint Python code in `src/` using Ruff    |
| `make test`   | Run tests using pytest                   |
| `make clean`  | Remove `.pyc` files and `__pycache__/`   |
| `make help`   | Show this help message                   |

> All commands run inside Poetry environment using `POETRY=poetry run`.

---

## ✅ Notes

- Ready-to-use skeleton for new Python projects
- Built-in **linting** (ruff), **formatting** (black), and **testing** (pytest)
- Designed for Poetry workflows and easy **CI/CD integration**
- Can be extended with **Docker support** or CI/CD pipelines

---

## 🔗 Usage Examples

### Format, lint, and test everything

```bash
make all
```

### Format code only

```bash
make format
```

### Run tests

```bash
make test
```

### Clean compiled Python files

```bash
make clean
```

## 🐳 Docker

Build Docker image:

```bash
docker build -t project:local .
```

Run Docker container:

```bash
docker run --rm --env-file .env project:local
```

## 🐳 Docker Compose

Run with Docker Compose:

```bash
docker-compose up --build
```
