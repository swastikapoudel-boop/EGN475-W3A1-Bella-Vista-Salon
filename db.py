
import sqlite3
import click
from flask import current_app, g


def get_db():
    """Connect to the application's SQLite database."""
    if "db" not in g:
        g.db = sqlite3.connect(
            current_app.config["DATABASE"]
        )
        g.db.row_factory = sqlite3.Row
        g.db.execute("PRAGMA foreign_keys = ON")

    return g.db


def close_db(e=None):
    """Close the database connection after each request."""
    db = g.pop("db", None)

    if db is not None:
        db.close()


def init_db():
    """Create database tables using schema.sql."""
    db = get_db()

    with current_app.open_resource("schema.sql") as file:
        db.executescript(file.read().decode("utf8"))

    click.echo("Initialized the database.")


@click.command("init-db")
def init_db_command():
    """Clear existing data and create new tables."""
    init_db()


def init_app(app):
    """Register database functions with Flask."""
    app.teardown_appcontext(close_db)
    app.cli.add_command(init_db_command)
