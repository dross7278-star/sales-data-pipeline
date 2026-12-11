"""Vercel serverless entry point for the Northstar dashboard.

Vercel's Python runtime looks for a WSGI-compatible ``app`` variable in this
module. The project keeps its code under ``src/``, so make that importable
before loading the Flask app.
"""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "src"))

from sales_pipeline.web import app  # noqa: E402,F401
