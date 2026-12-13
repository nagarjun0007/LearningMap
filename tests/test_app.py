from contextlib import closing
import sqlite3
import unittest
from pathlib import Path

from flask import template_rendered

from app import app


class LearningMapTests(unittest.TestCase):
    def setUp(self):
        app.config["TESTING"] = True
        self.client = app.test_client()

    def test_home_links_to_roadmap(self):
        response = self.client.get("/")
        self.assertEqual(response.status_code, 200)
        self.assertIn(b'href="/roadmaps/data-engineering"', response.data)
        self.assertIn(b"Data Engineering", response.data)

    def test_roadmap_keeps_courses_and_navigation(self):
        response = self.client.get("/roadmaps/data-engineering")
        self.assertEqual(response.status_code, 200)
        self.assertIn(b'href="/"', response.data)
        self.assertIn(b"XEqTRwT9cW4", response.data)
        self.assertIn(b"_h7sRtwTCBs", response.data)
        self.assertIn(b"MFK7M9RS85I", response.data)
        self.assertIn(b"7 stages", response.data)
        self.assertNotIn(b'id="azure"', response.data)

    def test_unknown_roadmap_is_not_found(self):
        self.assertEqual(self.client.get("/roadmaps/not-a-roadmap").status_code, 404)

    def test_roadmap_uses_local_plan_template(self):
        rendered = []

        def record_template(sender, template, context, **extra):
            rendered.append(template.name)

        with template_rendered.connected_to(record_template, app):
            self.client.get("/roadmaps/data-engineering")
        self.assertEqual(rendered, ["Data_Engineering_Plan.html"])

    def test_sql_practice_and_downloads(self):
        roadmap = self.client.get("/roadmaps/data-engineering")
        self.assertIn(b'href="/resources/sql"', roadmap.data)
        response = self.client.get("/resources/sql")
        self.assertEqual(response.status_code, 200)
        self.assertIn(b"CREATE TABLE customers", response.data)
        self.assertIn(b"Find customers who live in Seattle", response.data)
        for filename in ("sales_setup.sql", "questions.txt"):
            download = self.client.get(f"/resources/sql/files/{filename}")
            self.assertEqual(download.status_code, 200)
            self.assertIn("attachment", download.headers["Content-Disposition"])
            download.close()
        self.assertEqual(self.client.get("/resources/sql/files/app.py").status_code, 404)

    def test_sql_dataset_can_answer_practice_questions(self):
        script = (
            Path(app.root_path) / "learning_resources" / "sql" / "sales_setup.sql"
        ).read_text(encoding="utf-8")
        with closing(sqlite3.connect(":memory:")) as connection:
            connection.executescript(script)
            self.assertEqual(
                connection.execute(
                    "SELECT customer_name FROM customers WHERE city = 'Seattle' ORDER BY customer_name"
                ).fetchall(),
                [("Ava Patel",), ("Maya Smith",)],
            )
            self.assertEqual(
                connection.execute(
                    "SELECT SUM(i.quantity * i.unit_price) FROM order_items i "
                    "JOIN orders o ON i.order_id = o.order_id WHERE o.status = 'completed'"
                ).fetchone()[0],
                182.0,
            )


if __name__ == "__main__":
    unittest.main()
