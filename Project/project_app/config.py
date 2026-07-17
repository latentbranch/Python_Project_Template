# ==========================================================
# Script:      config.py
# Version:     1.0.0
# Author:      Kyle May
# Created:     2026-07-17
# Description: Defines stable project paths and constants.
# ==========================================================

"""Stable configuration values shared across the application."""

from pathlib import Path

PROJECT_ROOT = Path(__file__).resolve().parent.parent
DOCS_DIR = PROJECT_ROOT / "docs"
LOGS_DIR = PROJECT_ROOT / "logs"
OUTPUTS_DIR = PROJECT_ROOT / "outputs"
SECRET_DIR = PROJECT_ROOT / "secret"
SRC_DIR = PROJECT_ROOT / "src"

APPLICATION_NAME = "Python Project Template"
DEFAULT_LOG_NAME = "project"
