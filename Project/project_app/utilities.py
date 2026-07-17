# ==========================================================
# Script:      utilities.py
# Version:     1.0.0
# Author:      Kyle May
# Created:     2026-07-17
# Description: Provides general-purpose project helper functions.
# ==========================================================

"""General-purpose utility functions."""

from pathlib import Path
from typing import Any
import json


def ensure_directories(*directories: Path) -> None:
    """Create each supplied directory when it does not exist."""

    for directory in directories:
        directory.mkdir(parents=True, exist_ok=True)


def write_json(path: Path, data: Any) -> None:
    """Write JSON data using UTF-8 and readable indentation."""

    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, indent=4), encoding="utf-8")
