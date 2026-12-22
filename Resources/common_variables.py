"""Load local PostgreSQL settings for Robot Framework."""

import os
from pathlib import Path

from dotenv import load_dotenv


def get_variables():
    project_root = Path(__file__).resolve().parents[1]
    load_dotenv(project_root / ".env")

    password = os.getenv("DB_PASSWORD")
    if not password:
        raise ValueError(
            "DB_PASSWORD is missing. Set it in the project .env file before running tests."
        )

    return {
        "DB_HOST": os.getenv("DB_HOST", "localhost"),
        "DB_PORT": os.getenv("DB_PORT", "5432"),
        "DB_NAME": os.getenv("DB_NAME", "student_db"),
        "DB_USER": os.getenv("DB_USER", "postgres"),
        "DB_PASSWORD": password,
    }
