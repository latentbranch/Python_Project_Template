# ==========================================================
# Script:      headers.py
# Version:     1.0.0
# Author:      Kyle May
# Created:     2026-07-17
# Description: Provides reusable console headings and banners.
# ==========================================================

"""Console display helpers."""


def build_header(title: str, width: int = 60, character: str = "=") -> str:
    """Return a centered, three-line console header."""

    if width < len(title) + 2:
        width = len(title) + 2

    border = character * width
    return f"{border}\n{title.center(width)}\n{border}"
