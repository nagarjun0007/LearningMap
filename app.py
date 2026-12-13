from pathlib import Path

from flask import Flask, abort, render_template, send_from_directory

app = Flask(__name__)
SQL_RESOURCES = Path(app.root_path) / "learning_resources" / "sql"
SQL_FILES = {"sales_setup.sql", "questions.txt"}


@app.get("/")
def home():
    return render_template("index.html")


@app.get("/roadmaps/data-engineering")
def data_engineering():
    return render_template("Data_Engineering_Plan.html")


@app.get("/resources/sql")
def sql_resources():
    return render_template(
        "sql_resources.html",
        setup_sql=(SQL_RESOURCES / "sales_setup.sql").read_text(encoding="utf-8"),
        questions=(SQL_RESOURCES / "questions.txt").read_text(encoding="utf-8"),
    )


@app.get("/resources/sql/files/<filename>")
def sql_resource_file(filename):
    if filename not in SQL_FILES:
        abort(404)
    return send_from_directory(SQL_RESOURCES, filename, as_attachment=True)
