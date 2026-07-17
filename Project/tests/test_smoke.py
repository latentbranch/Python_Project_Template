# ==========================================================
# Script:      test_smoke.py
# Version:     1.0.0
# Author:      Kyle May
# Created:     2026-07-17
# Description: Verifies the template imports and starts cleanly.
# ==========================================================

"""Basic smoke tests for the template."""

from project_app import __version__
from project_app.headers import build_header


def test_version_is_defined() -> None:
    assert __version__


def test_header_contains_title() -> None:
    assert "Template" in build_header("Template")
