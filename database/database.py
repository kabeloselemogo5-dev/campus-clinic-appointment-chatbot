import sqlite3
from pathlib import Path


# Get the database folder location
BASE_DIR = Path(__file__).resolve().parent

# Define the database file location
DATABASE_PATH = BASE_DIR / "campus_clinic.db"

# Define the SQL schema file location
SCHEMA_PATH = BASE_DIR / "schema.sql"


def get_connection():
    """Create and return a connection to the SQLite database."""

    connection = sqlite3.connect(DATABASE_PATH)

    # Enable foreign key constraints
    connection.execute("PRAGMA foreign_keys = ON")

    # Return database records as dictionary-like rows
    connection.row_factory = sqlite3.Row

    return connection


def initialize_database():
    """Create database tables using the schema.sql file."""

    connection = get_connection()

    try:
        with open(SCHEMA_PATH, "r", encoding="utf-8") as schema_file:
            schema = schema_file.read()

        connection.executescript(schema)

        print("Database initialized successfully!")

    finally:
        connection.close()


if __name__ == "__main__":
    initialize_database()